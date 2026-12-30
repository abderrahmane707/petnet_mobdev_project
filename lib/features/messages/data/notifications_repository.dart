import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';
import 'package:sqflite/sqflite.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';

class NotificationsRepository {
  static const String _table = 'notifications';

  /// Get all notifications from SQLite.
  Future<List<AppNotification>> all() async {
    final db = await DbHelper.instance.database;

    final rows = await db.query(
      _table,
      orderBy: 'is_today DESC, rowid DESC',
    );

    return rows.map((row) => AppNotification.fromMap(row)).toList();
  }

  /// Save an incoming Firebase notification.
  Future<ReturnResult> saveIncoming({
    required String id,
    required String kind,
    required String title,
    String subtitle = '',
    String? animalId,
    String? conversationId,
  }) async {
    if (id.trim().isEmpty || title.trim().isEmpty) {
      return const ReturnResult.fail('Invalid notification');
    }

    try {
      final now = DateTime.now();

      final hh = now.hour.toString().padLeft(2, '0');
      final mm = now.minute.toString().padLeft(2, '0');

      final db = await DbHelper.instance.database;

      await db.insert(
        _table,
        {
          'id': id,
          'kind': kind,
          'title': title.trim(),
          'subtitle': subtitle.trim(),
          'time': '$hh:$mm',
          'unread': 1,
          'animal_id': animalId,
          'conversation_id': conversationId,
          'is_today': 1,
        },
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );

      return const ReturnResult.ok();
    } catch (e) {
      return const ReturnResult.fail(
        'Could not save the notification',
      );
    }
  }

  /// Mark one notification as read.
  Future<ReturnResult> markRead(String id) async {
    try {
      final db = await DbHelper.instance.database;

      await _markCloudRead(db, 'id = ?', [id]);
      await db.update(
        _table,
        {'unread': 0},
        where: 'id = ?',
        whereArgs: [id],
      );

      return const ReturnResult.ok();
    } catch (e) {
      return const ReturnResult.fail(
        'Could not update the notification',
      );
    }
  }

  /// Mark all notifications as read.
  Future<ReturnResult> markAllRead() async {
    try {
      final db = await DbHelper.instance.database;

      await _markCloudRead(db, 'unread = ?', [1]);
      await db.update(
        _table,
        {'unread': 0},
      );

      return const ReturnResult.ok(
        'All notifications marked as read',
      );
    } catch (e) {
      return const ReturnResult.fail(
        'Could not update the notifications',
      );
    }
  }

  /// Also marks cloud rows as read, so they stay read after a new login.
  /// Not awaited: Firestore sends the write later when offline.
  Future<void> _markCloudRead(
    Database db,
    String where,
    List<Object?> args,
  ) async {
    final rows = await db.query(
      _table,
      columns: ['remote_id'],
      where: '($where) AND remote_id IS NOT NULL',
      whereArgs: args,
    );
    if (rows.isEmpty) return;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    for (final row in rows) {
      unawaited(FirebaseFirestore.instance
          .collection(CloudPaths.users)
          .doc(uid)
          .collection(CloudPaths.notificationsSub)
          .doc(row['remote_id'] as String)
          .update({CloudPaths.read: true}).catchError(
              (Object e) => debugPrint('[notifications] read failed: $e')));
    }
  }

  /// Writes a notification for another user (chat, requests, plans).
  /// Never throws: a failed notification must not break the action itself.
  Future<void> notify({
    required String toUid,
    required String kind,
    required String title,
    required String body,
    String? animalId,
    String? conversationId,
  }) async {
    if (toUid.isEmpty) return;
    try {
      await FirebaseFirestore.instance
          .collection(CloudPaths.users)
          .doc(toUid)
          .collection(CloudPaths.notificationsSub)
          .add({
        CloudPaths.kind: kind,
        CloudPaths.title: title,
        CloudPaths.body: body,
        CloudPaths.animalId: animalId,
        CloudPaths.conversationId: conversationId,
        CloudPaths.read: false,
        CloudPaths.createdAt: FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('[notifications] notify failed: $e');
    }
  }
}