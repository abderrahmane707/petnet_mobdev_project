import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_listener.dart';
import 'package:sqflite/sqflite.dart';

/// Live Firestore -> SQLite sync listener for the Community Directory:
/// - `users` where `role == 'shelter'` (public fields only) -> `organizations`
///   with `type = 'shelter'` and `owner_uid = doc.id`.
/// - `organizations` (vets and pet stores only) -> `organizations` with
///   `owner_uid = null`.
///
/// Cached rows stay readable offline and across account switches.
class DirectorySync extends SyncListener {
  DirectorySync._();

  static final DirectorySync instance = DirectorySync._();

  static const String _table = 'organizations';

  Future<void> _serialQueue = Future<void>.value();
  int _generation = 0;

  @override
  String get name => 'directory';

  @override
  Future<void> start(String uid) async {
    final gen = ++_generation;
    await cancelAll();
    if (gen != _generation) return;

    try {
      final sheltersQuery = FirebaseFirestore.instance
          .collection(CloudPaths.users)
          .where(CloudPaths.role, isEqualTo: 'shelter');
      track(
        sheltersQuery.snapshots().listen(
          (snapshot) {
            _serialQueue = _serialQueue
                .then((_) => _processShelters(snapshot, gen))
                .catchError((Object e, StackTrace st) {
              log('shelters snapshot error: $e');
            });
          },
          onError: (Object e) => log('shelters listener error: $e'),
        ),
      );
    } catch (e) {
      log('failed to attach shelters listener: $e');
    }

    try {
      final orgsQuery =
          FirebaseFirestore.instance.collection(CloudPaths.organizations);
      track(
        orgsQuery.snapshots().listen(
          (snapshot) {
            _serialQueue = _serialQueue
                .then((_) => _processOrganizations(snapshot, gen))
                .catchError((Object e, StackTrace st) {
              log('organizations snapshot error: $e');
            });
          },
          onError: (Object e) => log('organizations listener error: $e'),
        ),
      );
    } catch (e) {
      log('failed to attach organizations listener: $e');
    }
  }

  @override
  Future<void> stop() async {
    ++_generation;
    await super.stop();
  }

  @override
  Future<void> clearLocal() async {
    // Intentionally empty: the directory cache stays readable offline.
  }

  Future<void> _processShelters(
    QuerySnapshot<Map<String, dynamic>> snapshot,
    int gen,
  ) async {
    if (gen != _generation) return;
    final fromCache = snapshot.metadata.isFromCache;
    var changed = false;

    try {
      final db = await DbHelper.instance.database;
      await db.transaction((txn) async {
        for (final change in snapshot.docChanges) {
          final id = change.doc.id;
          if (change.type == DocumentChangeType.removed) {
            if (!fromCache) {
              final count = await txn.delete(
                _table,
                where: 'id = ? AND type = ?',
                whereArgs: [id, 'shelter'],
              );
              if (count > 0) changed = true;
            }
            continue;
          }

          final data = change.doc.data();
          if (data == null) continue;
          final orgName = _cleanString(data[CloudPaths.orgName]);
          final displayName =
              orgName.isNotEmpty ? orgName : _cleanString(data[CloudPaths.name]);
          if (displayName.isEmpty) continue;

          await txn.insert(
            _table,
            {
              'id': id,
              'name': displayName,
              'type': 'shelter',
              'wilaya': _cleanString(data[CloudPaths.wilaya]),
              'phone': _cleanString(data[CloudPaths.contactPhone]),
              'verified': data[CloudPaths.verified] == true ? 1 : 0,
              'owner_uid': id,
            },
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
          changed = true;
        }
      });

      if (changed && gen == _generation) {
        notifyChanged();
      }
    } catch (e) {
      log('failed to apply shelters snapshot: $e');
    }
  }

  Future<void> _processOrganizations(
    QuerySnapshot<Map<String, dynamic>> snapshot,
    int gen,
  ) async {
    if (gen != _generation) return;
    final fromCache = snapshot.metadata.isFromCache;
    var changed = false;

    try {
      final db = await DbHelper.instance.database;
      await db.transaction((txn) async {
        for (final change in snapshot.docChanges) {
          final id = change.doc.id;
          if (change.type == DocumentChangeType.removed) {
            if (!fromCache) {
              final count = await txn.delete(
                _table,
                where: 'id = ? AND owner_uid IS NULL',
                whereArgs: [id],
              );
              if (count > 0) changed = true;
            }
            continue;
          }

          final data = change.doc.data();
          if (data == null) continue;
          final normalizedType = _normalizeOrgType(data[CloudPaths.type]);
          if (normalizedType == null) continue;

          final name = _cleanString(data[CloudPaths.name]);
          if (name.isEmpty) continue;

          await txn.insert(
            _table,
            {
              'id': id,
              'name': name,
              'type': normalizedType,
              'wilaya': _cleanString(data[CloudPaths.wilaya]),
              'phone': _cleanString(data[CloudPaths.phone]),
              'verified': data[CloudPaths.verified] == true ? 1 : 0,
              'owner_uid': null,
            },
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
          changed = true;
        }
      });

      if (changed && gen == _generation) {
        notifyChanged();
      }
    } catch (e) {
      log('failed to apply organizations snapshot: $e');
    }
  }

  String _cleanString(Object? value) =>
      value is String ? value.trim() : '';

  String? _normalizeOrgType(Object? value) {
    final raw = _cleanString(value).toLowerCase();
    if (raw == 'vet') return 'vet';
    if (raw == 'pet_store' || raw == 'pet store') return 'pet_store';
    return null;
  }
}
