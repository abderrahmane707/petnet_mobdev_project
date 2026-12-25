import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:sqflite/sqflite.dart';

/// Tiny key/value helper over the SQLite `sync_state` table (`key`, `value`).
class SyncStateStore {
  SyncStateStore._();

  static const String _table = 'sync_state';

  static Future<String?> get(String key, {DatabaseExecutor? executor}) async {
    final db = executor ?? await DbHelper.instance.database;
    final rows = await db.query(
      _table,
      columns: ['value'],
      where: 'key = ?',
      whereArgs: [key],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return rows.first['value'] as String?;
  }

  static Future<void> set(
    String key,
    String value, {
    DatabaseExecutor? executor,
  }) async {
    final db = executor ?? await DbHelper.instance.database;
    await db.insert(
      _table,
      {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
