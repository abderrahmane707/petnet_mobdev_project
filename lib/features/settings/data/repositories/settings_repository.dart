import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:sqflite/sqflite.dart';

class SettingsRepository {
  static const languages = ['en', 'fr', 'ar'];

  Future<Map<String, String>> loadAll() async {
    final db = await DbHelper.instance.database;
    final rows = await db.query('settings');
    return {
      for (final row in rows)
        row['key'] as String: (row['value'] as String?) ?? '',
    };
  }

  Future<ReturnResult> setLanguage(String code) {
    if (!languages.contains(code)) {
      return Future.value(const ReturnResult.fail('Unknown language'));
    }
    return _set('language', code);
  }

  Future<ReturnResult> setFlag(String key, bool value) {
    const allowed = ['push', 'previews', 'has_plus'];
    if (!allowed.contains(key)) {
      return Future.value(const ReturnResult.fail('Unknown setting'));
    }
    return _set(key, value.toString());
  }

  Future<ReturnResult> _set(String key, String value) async {
    try {
      final db = await DbHelper.instance.database;
      await db.insert(
        'settings',
        {'key': key, 'value': value},
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return const ReturnResult.ok();
    } catch (_) {
      return const ReturnResult.fail('Could not save the setting');
    }
  }
}