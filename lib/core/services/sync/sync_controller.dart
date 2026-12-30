// Sync infrastructure: this class is the ONLY place besides repositories that
// touches the personal SQLite tables (saved_animals, requests, conversations,
// messages, notifications) to enforce session isolation across accounts.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_sync.dart';
import 'package:petnet_mobdev_project/features/messages/data/messages_sync.dart';
import 'package:petnet_mobdev_project/features/organizations/data/directory_sync.dart';
import 'package:petnet_mobdev_project/features/saved/data/saved_sync.dart';
import 'package:sqflite/sqflite.dart';

import 'notifications_sync.dart';
import 'profile_sync.dart';
import 'requests_sync.dart';
import 'subscription_sync.dart';
import 'sync_listener.dart';

List<SyncListener> _buildDefaultListeners() => [
      // Member A:
      AnimalsSync.instance,
      SavedSync.instance,
      MessagesSync.instance,
      DirectorySync.instance,

      // Member B:
      RequestsSync.instance,
      NotificationsSync.instance,
      ProfileSync.instance,
      SubscriptionSync.instance,
    ];

/// Coordinates all registered [SyncListener] instances and enforces session
/// isolation when the signed-in user changes or signs out.
class SyncController {
  SyncController._() {
    _listeners.addAll(_buildDefaultListeners());
  }

  static final SyncController instance = SyncController._();

  static const String _syncUidKey = 'sync_uid';

  static const List<String> personalTables = [
    'saved_animals',
    'requests',
    'conversations',
    'messages',
    'notifications',
  ];

  final List<SyncListener> _listeners = [];
  final StreamController<void> _sessionReset =
      StreamController<void>.broadcast();

  bool _running = false;
  String? _uid;
  int _generation = 0;

  bool get isRunning => _running;

  String? get uid => _uid;

  /// Emits after the five personal tables are cleared (either during [start]
  /// when the stored uid differs, or during [stop] when `clear` is true).
  Stream<void> get sessionReset => _sessionReset.stream;

  void register(SyncListener listener) {
    if (!_listeners.contains(listener)) {
      _listeners.add(listener);
    }
  }

  /// Starts sync for [uid].
  ///
  /// Does nothing if already running for the same [uid]. If running for a
  /// different uid, stops existing listeners first. If the stored `sync_uid`
  /// differs from [uid], clears the personal tables, calls `clearLocal()` on
  /// every registered listener, emits [sessionReset], and stores [uid].
  /// Returns once listeners are attached without waiting for first snapshots.
  Future<void> start(String uid) async {
    if (uid.isEmpty) {
      _log('start called with empty uid; ignoring.');
      return;
    }
    if (_running && _uid == uid) return;

    final startGen = ++_generation;

    if (_running && _uid != uid) {
      _running = false;
      _uid = null;
      await _stopListeners();
      if (startGen != _generation) return;
    }

    final storedUid = await _readStoredUid();
    if (startGen != _generation) return;

    if (storedUid != uid) {
      await _clearPersonalTables(clearStoredUid: false);
      if (startGen != _generation) return;
      await _clearListenersLocal();
      if (startGen != _generation) return;
      _emitSessionReset();
    }

    await _writeStoredUid(uid);
    if (startGen != _generation) return;

    _uid = uid;
    _running = true;

    final listeners = List<SyncListener>.of(_listeners);
    for (final listener in listeners) {
      if (startGen != _generation) return;
      try {
        await listener.start(uid);
      } catch (e, st) {
        _log('listener ${listener.name} start failed: $e\n$st');
      }
      if (startGen != _generation) {
        try {
          await listener.stop();
        } catch (e) {
          _log('listener ${listener.name} stop after abort failed: $e');
        }
        return;
      }
    }
  }

  /// Stops all listeners safely (never throws). When [clear] is true, clears
  /// the five personal tables and the stored `sync_uid`, calls `clearLocal()`
  /// on each listener, and emits [sessionReset].
  Future<void> stop({bool clear = true}) async {
    ++_generation;
    _running = false;
    _uid = null;

    await _stopListeners();

    if (clear) {
      await _clearPersonalTables(clearStoredUid: true);
      await _clearListenersLocal();
      _emitSessionReset();
    }
  }

  Future<void> _stopListeners() async {
    final listeners = List<SyncListener>.of(_listeners);
    for (final listener in listeners) {
      try {
        await listener.stop();
      } catch (e) {
        _log('listener ${listener.name} stop failed: $e');
      }
    }
  }

  Future<void> _clearListenersLocal() async {
    final listeners = List<SyncListener>.of(_listeners);
    for (final listener in listeners) {
      try {
        await listener.clearLocal();
      } catch (e) {
        _log('listener ${listener.name} clearLocal failed: $e');
      }
    }
  }

  Future<String?> _readStoredUid() async {
    try {
      final db = await DbHelper.instance.database;
      final rows = await db.query(
        'settings',
        columns: ['value'],
        where: 'key = ?',
        whereArgs: [_syncUidKey],
        limit: 1,
      );
      if (rows.isEmpty) return null;
      return rows.first['value'] as String?;
    } catch (e) {
      _log('failed to read $_syncUidKey: $e');
      return null;
    }
  }

  Future<void> _writeStoredUid(String uid) async {
    try {
      final db = await DbHelper.instance.database;
      await db.insert(
        'settings',
        {'key': _syncUidKey, 'value': uid},
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      _log('failed to write $_syncUidKey: $e');
    }
  }

  Future<void> _clearPersonalTables({required bool clearStoredUid}) async {
    try {
      final db = await DbHelper.instance.database;
      await db.transaction((txn) async {
        for (final table in personalTables) {
          await txn.delete(table);
        }
        if (clearStoredUid) {
          await txn.delete(
            'settings',
            where: 'key = ?',
            whereArgs: [_syncUidKey],
          );
        }
      });
    } catch (e) {
      _log('failed to clear personal tables: $e');
    }
  }

  void _emitSessionReset() {
    if (!_sessionReset.isClosed) {
      _sessionReset.add(null);
    }
  }

  void _log(String message) {
    debugPrint('[sync] controller: $message');
  }
}