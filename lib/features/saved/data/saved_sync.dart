import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_listener.dart';
import 'package:sqflite/sqflite.dart';

/// Computes which animal ids should be added to or removed from the local
/// `saved_animals` table so it matches [remote].
///
/// When [fromCache] is `true`, [toRemove] is always empty so a stale or
/// offline cache snapshot never deletes locally saved items.
({Set<String> toAdd, Set<String> toRemove}) computeSavedDiff(
  Set<String> local,
  Set<String> remote, {
  required bool fromCache,
}) {
  final toAdd = remote.difference(local);
  final toRemove = fromCache ? <String>{} : local.difference(remote);
  return (toAdd: toAdd, toRemove: toRemove);
}

/// Live Firestore -> SQLite sync listener for `users/{uid}/saved`.
class SavedSync extends SyncListener {
  SavedSync._();

  static final SavedSync instance = SavedSync._();

  static const String _table = 'saved_animals';
  static const String _columnAnimalId = 'animal_id';

  Future<void> _serialQueue = Future<void>.value();
  int _generation = 0;

  @override
  String get name => 'saved';

  @override
  Future<void> start(String uid) async {
    final gen = ++_generation;
    await cancelAll();
    if (gen != _generation) return;

    try {
      final query = FirebaseFirestore.instance
          .collection(CloudPaths.users)
          .doc(uid)
          .collection(CloudPaths.savedSub);

      final sub = query.snapshots().listen(
        (snapshot) {
          _serialQueue = _serialQueue
              .then((_) => _processSnapshot(snapshot, gen))
              .catchError((Object e, StackTrace st) {
            log('snapshot processing error: $e');
          });
        },
        onError: (Object e, StackTrace st) {
          log('snapshot listener error: $e');
        },
      );
      track(sub);
    } catch (e) {
      log('failed to attach listener: $e');
    }
  }

  @override
  Future<void> stop() async {
    ++_generation;
    await super.stop();
  }

  @override
  Future<void> clearLocal() async {
    // Intentionally empty: SyncController already clears saved_animals on sign-out.
  }

  Future<void> _processSnapshot(
    QuerySnapshot<Map<String, dynamic>> snapshot,
    int gen,
  ) async {
    if (gen != _generation) return;

    final remoteIds = snapshot.docs.map((doc) => doc.id).toSet();
    final fromCache = snapshot.metadata.isFromCache;
    var changed = false;

    try {
      final db = await DbHelper.instance.database;
      await db.transaction((txn) async {
        final rows = await txn.query(_table, columns: [_columnAnimalId]);
        final localIds = rows
            .map((row) => row[_columnAnimalId] as String?)
            .whereType<String>()
            .toSet();

        final diff = computeSavedDiff(
          localIds,
          remoteIds,
          fromCache: fromCache,
        );
        if (diff.toAdd.isEmpty && diff.toRemove.isEmpty) return;

        for (final id in diff.toAdd) {
          await txn.insert(
            _table,
            {_columnAnimalId: id},
            conflictAlgorithm: ConflictAlgorithm.ignore,
          );
        }
        for (final id in diff.toRemove) {
          await txn.delete(
            _table,
            where: '$_columnAnimalId = ?',
            whereArgs: [id],
          );
        }
        changed = true;
      });

      if (changed && gen == _generation) {
        notifyChanged();
      }
    } catch (e) {
      log('failed to apply snapshot: $e');
    }
  }
}
