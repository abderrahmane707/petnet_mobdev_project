import 'package:flutter/foundation.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/sync/profile_sync.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:sqflite/sqflite.dart';

import '../models/user_model.dart';
import '../profile_validators.dart';

class ProfileRepository {
  Future<UserModel?> current() async {
    final db = await DbHelper.instance.database;
    final setting = await db.query(
      'settings',
      where: 'key = ?',
      whereArgs: ['current_user_id'],
      limit: 1,
    );
    if (setting.isEmpty) return null;
    final id = setting.first['value'] as String?;
    if (id == null || id.isEmpty) return null;

    final rows = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return UserModel.fromMap(rows.first);
  }

  Future<ReturnResult> save(UserModel user) async {
    final error = validateProfileName(user.name) ??
        validateProfileEmail(user.email) ??
        validateProfilePhone(user.phone) ??
        validateProfileWilaya(user.wilaya);
    if (error != null) return ReturnResult.fail(error);

    try {
      await ProfileSync.instance.push(user);
      final db = await DbHelper.instance.database;
      final count = await db.update(
        'users',
        user.toMap(),
        where: 'id = ?',
        whereArgs: [user.id],
      );
      if (count == 0) return const ReturnResult.fail('Profile not found');
      return const ReturnResult.ok('Profile updated');
    } catch (e) {
      debugPrint('[profile] save failed: $e');
      return ReturnResult.fail('Could not save the profile: $e');
    }
  }

  Future<ReturnResult> create(UserModel user) async {
    if (user.id.isEmpty) return const ReturnResult.fail('Missing user id');
    final error = validateProfileName(user.name) ??
        validateProfileEmail(user.email);
    if (error != null) return ReturnResult.fail(error);

    try {
      final db = await DbHelper.instance.database;
      await db.insert(
        'users',
        user.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      await setCurrent(user.id);
      return const ReturnResult.ok();
    } catch (_) {
      return const ReturnResult.fail('Could not create the profile');
    }
  }

  Future<void> setCurrent(String id) async {
    final db = await DbHelper.instance.database;
    await db.insert(
      'settings',
      {'key': 'current_user_id', 'value': id},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}