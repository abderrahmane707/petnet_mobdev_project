import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/features/organizations/data/organization_data.dart';

/// Reads community directory entries strictly from the local SQLite
/// `organizations` table.
class DirectoryRepository {
  static const String _table = 'organizations';

  Future<List<Organization>> all() async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      _table,
      orderBy: 'name COLLATE NOCASE ASC',
    );
    return rows.map(Organization.fromMap).toList();
  }

  /// Looks up a public phone number for a shelter account by [ownerUid].
  Future<String?> phoneForOwner(String ownerUid) async {
    final trimmed = ownerUid.trim();
    if (trimmed.isEmpty) return null;
    try {
      final db = await DbHelper.instance.database;
      final rows = await db.query(
        _table,
        columns: ['phone'],
        where: 'owner_uid = ?',
        whereArgs: [trimmed],
        limit: 1,
      );
      if (rows.isEmpty) return null;
      final phone = (rows.first['phone'] as String?)?.trim() ?? '';
      return phone.isEmpty ? null : phone;
    } catch (_) {
      return null;
    }
  }
}
