import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_listener.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_state_store.dart';
import 'package:petnet_mobdev_project/core/utils/distance.dart';
import 'package:petnet_mobdev_project/features/animals/data/animal_photos_repository.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_logic.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';
import 'package:sqflite/sqflite.dart';

/// Live, incremental Firestore -> SQLite sync listener for the `animals`
/// collection.
///
/// - First sync (no cursor): listens to the newest 300 documents ordered by
///   `updatedAt` descending.
/// - Subsequent syncs: listens to all documents with `updatedAt >= cursor`
///   ordered by `updatedAt` ascending (no limit).
/// - Ignores `DocumentChangeType.removed` completely (documents leaving the
///   300-item window must never delete local rows). Deletions arrive as soft
///   deletes (`status == 'deleted'`).
/// - Leaves the local `animals` cache intact across account switches.
class AnimalsSync extends SyncListener {
  AnimalsSync._();

  static final AnimalsSync instance = AnimalsSync._();

  static const String _cursorKey = 'animals_last_sync';
  static const int _initialLimit = 300;
  static const String _animalsTable = 'animals';
  static const String _savedTable = 'saved_animals';
  // Teammate's post flow sets cover_state = 'synced' for local-file listings
  // and does not define a thumbnail-only state, so use 'thumb' per spec.
  static const String _thumbCoverState = 'thumb';

  final AnimalPhotosRepository _photosRepository = AnimalPhotosRepository();

  Future<void> _serialQueue = Future<void>.value();
  int _generation = 0;

  @override
  String get name => 'animals';

  @override
  Future<void> start(String uid) async {
    final gen = ++_generation;
    await cancelAll();
    if (gen != _generation) return;

    int? cursorMs;
    try {
      final raw = await SyncStateStore.get(_cursorKey);
      if (raw != null && raw.trim().isNotEmpty) {
        cursorMs = int.tryParse(raw.trim());
      }
    } catch (e) {
      log('failed to read cursor $_cursorKey: $e');
    }
    if (gen != _generation) return;

    try {
      final collection =
          FirebaseFirestore.instance.collection(CloudPaths.animals);
      final Query<Map<String, dynamic>> query = cursorMs == null
          ? collection
              .orderBy(CloudPaths.updatedAt, descending: true)
              .limit(_initialLimit)
          : collection
              .where(
                CloudPaths.updatedAt,
                isGreaterThanOrEqualTo:
                    Timestamp.fromMillisecondsSinceEpoch(cursorMs),
              )
              .orderBy(CloudPaths.updatedAt);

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
    // Intentionally empty: the animals cache stays across account switches.
  }

  Future<void> _processSnapshot(
    QuerySnapshot<Map<String, dynamic>> snapshot,
    int gen,
  ) async {
    if (gen != _generation) return;

    final relevant = snapshot.docChanges
        .where((c) =>
            c.type == DocumentChangeType.added ||
            c.type == DocumentChangeType.modified)
        .toList();
    if (relevant.isEmpty) return;

    final userWilaya = await _currentUserWilaya();
    if (gen != _generation) return;

    final cacheToDelete = <String>[];
    var wroteAnything = false;

    try {
      final db = await DbHelper.instance.database;
      await db.transaction((txn) async {
        final existingCols = await _readColumns(txn, _animalsTable);
        final hasWilaya = existingCols.contains('wilaya');
        final hasUpdatedAt = existingCols.contains('updated_at');
        final hasDistanceKm = existingCols.contains('distance_km');
        final hasImage = existingCols.contains('image');
        final hasCoverState = existingCols.contains('cover_state');
        final hasWaitingDays = existingCols.contains('waiting_days');

        final rawCursor = await SyncStateStore.get(_cursorKey, executor: txn);
        final currentCursor =
            rawCursor == null ? null : int.tryParse(rawCursor.trim());
        int? maxUpdatedAt;

        for (final change in relevant) {
          final data = change.doc.data();
          final action = decideAnimalSyncAction(
            isRemoved: change.type == DocumentChangeType.removed,
            data: data,
          );
          if (action == AnimalSyncAction.ignoreRemoved ||
              action == AnimalSyncAction.skipPending ||
              data == null) {
            continue;
          }

          final animal = Animal.fromCloudMap(change.doc.id, data);
          final updatedAt = animal.updatedAt;
          if (updatedAt == null) continue;

          if (maxUpdatedAt == null || updatedAt > maxUpdatedAt) {
            maxUpdatedAt = updatedAt;
          }

          if (action == AnimalSyncAction.deleteLocal) {
            await txn.delete(
              _animalsTable,
              where: 'id = ?',
              whereArgs: [animal.id],
            );
            await txn.delete(
              _savedTable,
              where: 'animal_id = ?',
              whereArgs: [animal.id],
            );
            cacheToDelete.add(animal.id);
            wroteAnything = true;
            continue;
          }

          final selectCols = <String>[
            'id',
            if (hasUpdatedAt) 'updated_at',
            if (hasDistanceKm) 'distance_km',
          ];
          final existingRows = await txn.query(
            _animalsTable,
            columns: selectCols,
            where: 'id = ?',
            whereArgs: [animal.id],
            limit: 1,
          );

          final row = <String, Object?>{};
          animal
              .toSyncRow(includeWilaya: hasWilaya)
              .forEach((key, value) {
            if (existingCols.contains(key)) {
              row[key] = value;
            }
          });

          final computedDistance =
              distanceBetweenWilayas(userWilaya, animal.wilaya);

          if (existingRows.isEmpty) {
            row['id'] = animal.id;
            if (hasImage) row['image'] = '';
            if (hasCoverState) row['cover_state'] = _thumbCoverState;
            if (hasDistanceKm) row['distance_km'] = computedDistance ?? 0.0;
            if (hasWaitingDays) row['waiting_days'] = animal.waitingDays;

            await txn.insert(
              _animalsTable,
              row,
              conflictAlgorithm: ConflictAlgorithm.replace,
            );
            wroteAnything = true;
          } else {
            if (hasDistanceKm && computedDistance != null) {
              row['distance_km'] = computedDistance;
            }
            if (change.type == DocumentChangeType.modified && hasUpdatedAt) {
              final localUpdatedAt =
                  _parseMillis(existingRows.first['updated_at']);
              if (localUpdatedAt == null || updatedAt > localUpdatedAt) {
                cacheToDelete.add(animal.id);
              }
            }
            if (row.isNotEmpty) {
              await txn.update(
                _animalsTable,
                row,
                where: 'id = ?',
                whereArgs: [animal.id],
              );
              wroteAnything = true;
            }
          }
        }

        if (maxUpdatedAt != null &&
            (currentCursor == null || maxUpdatedAt > currentCursor)) {
          await SyncStateStore.set(
            _cursorKey,
            maxUpdatedAt.toString(),
            executor: txn,
          );
        }
      });

      for (final animalId in cacheToDelete.toSet()) {
        await _photosRepository.deleteCache(animalId);
      }

      if (wroteAnything && gen == _generation) {
        notifyChanged();
      }
    } catch (e) {
      log('failed to apply snapshot: $e');
    }
  }

  Future<String?> _currentUserWilaya() async {
    try {
      final repo = GetIt.I.isRegistered<ProfileRepository>()
          ? GetIt.I<ProfileRepository>()
          : ProfileRepository();
      final user = await repo.current();
      final wilaya = user?.wilaya.trim();
      return (wilaya == null || wilaya.isEmpty) ? null : wilaya;
    } catch (e) {
      log('could not read current user wilaya: $e');
      return null;
    }
  }

  Future<Set<String>> _readColumns(
    DatabaseExecutor executor,
    String table,
  ) async {
    final rows = await executor.rawQuery('PRAGMA table_info($table)');
    return {
      for (final row in rows)
        if (row['name'] is String) row['name'] as String,
    };
  }

  int? _parseMillis(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
