
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';
import 'package:sqflite/sqflite.dart';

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
}
