import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';
import 'package:sqflite/sqflite.dart';

/// Reads and writes the `notifications` table. Knows nothing about Firebase:
/// NotificationService turns an FCM message into plain values first.
class NotificationsRepository {
  Future<List<AppNotification>> all() async {
    final db = await DbHelper.instance.database;
    // New push messages first (newest on top), then the original list.
    final rows = await db.query(
      'notifications',
      orderBy: "is_today DESC, "
          "CASE WHEN id LIKE 'fcm_%' THEN 0 ELSE 1 END, "
          "CASE WHEN id LIKE 'fcm_%' THEN -rowid ELSE rowid END",
    );
    return rows.map(_fromRow).toList();
  }

  Future<ReturnResult> saveIncoming({
    required String id,
    required String kind,
    required String title,
    String subtitle = '',
    String? animalId,
  }) async {
    if (title.trim().isEmpty) {
      return const ReturnResult.fail('Empty notification');
    }
    try {
      final now = DateTime.now();
      final hh = now.hour.toString().padLeft(2, '0');
      final mm = now.minute.toString().padLeft(2, '0');

      final db = await DbHelper.instance.database;
      await db.insert(
        'notifications',
        {
          'id': id,
          'kind': kind,
          'title': title.trim(),
          'subtitle': subtitle.trim(),
          'time': '$hh:$mm',
          'unread': 1,
          'animal_id': animalId,
          'is_today': 1,
        },
        // The same message can arrive twice (open + tap): keep one row.
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
      return const ReturnResult.ok();
    } catch (_) {
      return const ReturnResult.fail('Could not save the notification');
    }
  }

  Future<ReturnResult> markRead(String id) async {
    try {
      final db = await DbHelper.instance.database;
      await db.update(
        'notifications',
        {'unread': 0},
        where: 'id = ?',
        whereArgs: [id],
      );
      return const ReturnResult.ok();
    } catch (_) {
      return const ReturnResult.fail('Could not update the notification');
    }
  }

  Future<ReturnResult> markAllRead() async {
    try {
      final db = await DbHelper.instance.database;
      await db.update('notifications', {'unread': 0});
      return const ReturnResult.ok('All notifications marked as read');
    } catch (_) {
      return const ReturnResult.fail('Could not update the notifications');
    }
  }

  AppNotification _fromRow(Map<String, Object?> row) {
    return AppNotification(
      id: row['id'] as String,
      title: (row['title'] as String?) ?? '',
      subtitle: (row['subtitle'] as String?) ?? '',
      time: (row['time'] as String?) ?? '',
      kind: _kindFrom(row['kind'] as String?),
      isToday: ((row['is_today'] as num?)?.toInt() ?? 1) == 1,
      unread: ((row['unread'] as num?)?.toInt() ?? 0) == 1,
      animalId: row['animal_id'] as String?,
    );
  }

  NotificationKind _kindFrom(String? value) {
    switch (value) {
      case 'request':
        return NotificationKind.request;
      case 'message':
        return NotificationKind.message;
      case 'adopted':
        return NotificationKind.adopted;
      case 'listing':
      default:
        return NotificationKind.listing;
    }
  }
}