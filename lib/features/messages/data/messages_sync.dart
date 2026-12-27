import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_listener.dart';
import 'package:petnet_mobdev_project/features/messages/data/messages_mapping.dart';

/// Live Firestore -> SQLite sync listener for `conversations` and each
/// conversation's `messages` subcollection.
class MessagesSync extends SyncListener {
  MessagesSync._();

  static final MessagesSync instance = MessagesSync._();

  static const String _conversationsTable = 'conversations';
  static const String _messagesTable = 'messages';

  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _conversationsSub;
  final Map<String, StreamSubscription<QuerySnapshot<Map<String, dynamic>>>>
      _messageSubs = {};
  Future<void> _serialQueue = Future<void>.value();
  int _generation = 0;

  @override
  String get name => 'messages';

  @override
  Future<void> start(String uid) async {
    final gen = ++_generation;
    await _cancelAllListeners();
    if (gen != _generation) return;

    try {
      final query = FirebaseFirestore.instance
          .collection(CloudPaths.conversations)
          .where(CloudPaths.participants, arrayContains: uid);

      _conversationsSub = query.snapshots().listen(
        (snapshot) {
          _serialQueue = _serialQueue
              .then((_) => _processConversationsSnapshot(snapshot, uid, gen))
              .catchError((Object e, StackTrace st) {
            log('conversations snapshot processing error: $e');
          });
        },
        onError: (Object e, StackTrace st) {
          log('conversations listener error: $e');
        },
      );
    } catch (e) {
      log('failed to attach conversations listener: $e');
    }
  }

  @override
  Future<void> stop() async {
    ++_generation;
    await _cancelAllListeners();
    await super.stop();
  }

  @override
  Future<void> clearLocal() async {
    // Intentionally empty: SyncController already clears conversations and
    // messages on sign-out.
  }

  Future<void> _cancelAllListeners() async {
    final convSub = _conversationsSub;
    _conversationsSub = null;
    if (convSub != null) {
      try {
        await convSub.cancel();
      } catch (e) {
        log('error cancelling conversations listener: $e');
      }
    }

    final pendingMessageSubs = _messageSubs.values.toList();
    _messageSubs.clear();
    for (final sub in pendingMessageSubs) {
      try {
        await sub.cancel();
      } catch (e) {
        log('error cancelling message listener: $e');
      }
    }
  }

  Future<void> _cancelMessageListener(String conversationId) async {
    final sub = _messageSubs.remove(conversationId);
    if (sub == null) return;
    try {
      await sub.cancel();
    } catch (e) {
      log('error cancelling message listener ($conversationId): $e');
    }
  }

  void _ensureMessageListener(String conversationId, String uid, int gen) {
    if (gen != _generation) return;
    if (_messageSubs.containsKey(conversationId)) return;

    try {
      final query = FirebaseFirestore.instance
          .collection(CloudPaths.conversations)
          .doc(conversationId)
          .collection(CloudPaths.messagesSub)
          .orderBy(CloudPaths.createdAt);

      final sub = query.snapshots().listen(
        (snapshot) {
          _serialQueue = _serialQueue
              .then(
                (_) => _processMessagesSnapshot(
                  conversationId,
                  snapshot,
                  uid,
                  gen,
                ),
              )
              .catchError((Object e, StackTrace st) {
            log('messages snapshot processing error ($conversationId): $e');
          });
        },
        onError: (Object e, StackTrace st) {
          log('messages listener error ($conversationId): $e');
        },
      );
      _messageSubs[conversationId] = sub;
    } catch (e) {
      log('failed to attach messages listener ($conversationId): $e');
    }
  }

  Future<void> _processConversationsSnapshot(
    QuerySnapshot<Map<String, dynamic>> snapshot,
    String uid,
    int gen,
  ) async {
    if (gen != _generation) return;

    final removedIds = <String>[];
    final activeIds = <String>[];
    var changed = false;

    try {
      final db = await DbHelper.instance.database;
      await db.transaction((txn) async {
        for (final change in snapshot.docChanges) {
          final convId = change.doc.id;
          if (change.type == DocumentChangeType.removed) {
            await txn.delete(
              _messagesTable,
              where: 'conversation_id = ?',
              whereArgs: [convId],
            );
            await txn.delete(
              _conversationsTable,
              where: 'id = ?',
              whereArgs: [convId],
            );
            removedIds.add(convId);
            changed = true;
            continue;
          }

          final data = change.doc.data();
          if (data == null) continue;
          final row = conversationRowFromCloud(convId, data, uid);
          final peerId = (row['peer_id'] as String?) ?? '';
          if (peerId.isEmpty) continue;

          final existing = await txn.query(
            _conversationsTable,
            columns: ['id', 'last_at', 'time'],
            where: 'id = ?',
            whereArgs: [convId],
            limit: 1,
          );

          if (existing.isEmpty) {
            await txn.insert(_conversationsTable, row);
          } else {
            if (row['last_at'] == null && existing.first['last_at'] != null) {
              row['last_at'] = existing.first['last_at'];
              if (((row['time'] as String?) ?? '').isEmpty) {
                row['time'] = existing.first['time'];
              }
            }
            await txn.update(
              _conversationsTable,
              row,
              where: 'id = ?',
              whereArgs: [convId],
            );
          }
          activeIds.add(convId);
          changed = true;
        }
      });

      for (final id in removedIds) {
        await _cancelMessageListener(id);
      }
      if (gen == _generation) {
        for (final id in activeIds) {
          _ensureMessageListener(id, uid, gen);
        }
      }
      if (changed && gen == _generation) {
        notifyChanged();
      }
    } catch (e) {
      log('failed to apply conversations snapshot: $e');
    }
  }

  Future<void> _processMessagesSnapshot(
    String conversationId,
    QuerySnapshot<Map<String, dynamic>> snapshot,
    String uid,
    int gen,
  ) async {
    if (gen != _generation) return;

    var changed = false;

    try {
      final db = await DbHelper.instance.database;
      await db.transaction((txn) async {
        for (final change in snapshot.docChanges) {
          final remoteId = change.doc.id;
          if (change.type == DocumentChangeType.removed) {
            if (change.doc.metadata.hasPendingWrites) {
              final deleted = await txn.delete(
                _messagesTable,
                where: 'remote_id = ?',
                whereArgs: [remoteId],
              );
              if (deleted > 0) changed = true;
            }
            continue;
          }

          final data = change.doc.data();
          if (data == null) continue;
          final row = messageRowFromCloud(conversationId, remoteId, data, uid);
          if (row == null) continue;

          final existing = await txn.query(
            _messagesTable,
            columns: ['id', 'created_at', 'time'],
            where: 'remote_id = ?',
            whereArgs: [remoteId],
            limit: 1,
          );

          if (existing.isEmpty) {
            if (row['created_at'] == null) {
              final now = DateTime.now();
              row['created_at'] = now.millisecondsSinceEpoch;
              row['time'] = timeLabel(now, now: now);
            }
            await txn.insert(_messagesTable, row);
            changed = true;
          } else {
            if (row['created_at'] == null) {
              row['created_at'] = existing.first['created_at'];
              row['time'] = existing.first['time'];
            }
            await txn.update(
              _messagesTable,
              row,
              where: 'remote_id = ?',
              whereArgs: [remoteId],
            );
            changed = true;
          }
        }
      });

      if (changed && gen == _generation) {
        notifyChanged();
      }
    } catch (e) {
      log('failed to apply messages snapshot ($conversationId): $e');
    }
  }
}
