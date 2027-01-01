import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:sqflite/sqflite.dart';

class SavedRepository {
  static const _table = 'saved_animals';
  static const _columnAnimalId = 'animal_id';

  Future<Set<String>> ids() async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(_table, columns: [_columnAnimalId]);
    return rows
        .map((row) => row[_columnAnimalId] as String?)
        .whereType<String>()
        .toSet();
  }

  Future<ReturnResult> toggle(String animalId) async {
    final trimmedId = animalId.trim();
    if (trimmedId.isEmpty) {
      return const ReturnResult.fail(
        'Invalid animal id.',
        code: 'animal_id_invalid',
      );
    }

    try {
      final db = await DbHelper.instance.database;
      final existing = await db.query(
        _table,
        columns: [_columnAnimalId],
        where: '$_columnAnimalId = ?',
        whereArgs: [trimmedId],
        limit: 1,
      );

      final uid = FirebaseAuth.instance.currentUser?.uid;

      if (existing.isNotEmpty) {
        await db.delete(
          _table,
          where: '$_columnAnimalId = ?',
          whereArgs: [trimmedId],
        );
        if (uid != null && uid.isNotEmpty) {
          unawaited(_removeFromCloud(uid, trimmedId));
        }
        return const ReturnResult.ok('Removed from saved');
      }

      await db.insert(
        _table,
        {_columnAnimalId: trimmedId},
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
      if (uid != null && uid.isNotEmpty) {
        unawaited(_addToCloud(uid, trimmedId));
      }
      return const ReturnResult.ok('Saved');
    } catch (_) {
      return const ReturnResult.fail(
        'Could not update saved animals.',
        code: 'saved_update_fail',
      );
    }
  }

  DocumentReference<Map<String, dynamic>> _savedDoc(
    String uid,
    String animalId,
  ) {
    return FirebaseFirestore.instance
        .collection(CloudPaths.users)
        .doc(uid)
        .collection(CloudPaths.savedSub)
        .doc(animalId);
  }

  Future<void> _addToCloud(String uid, String animalId) async {
    try {
      await _savedDoc(uid, animalId).set({
        CloudPaths.savedAt: FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('[saved] failed to save $animalId to cloud: $e');
    }
  }

  Future<void> _removeFromCloud(String uid, String animalId) async {
    try {
      await _savedDoc(uid, animalId).delete();
    } catch (e) {
      debugPrint('[saved] failed to remove $animalId from cloud: $e');
    }
  }
}
