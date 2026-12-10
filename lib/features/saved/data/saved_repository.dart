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
      return const ReturnResult.fail('Invalid animal id.');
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

      if (existing.isNotEmpty) {
        await db.delete(
          _table,
          where: '$_columnAnimalId = ?',
          whereArgs: [trimmedId],
        );
        return const ReturnResult.ok('Removed from saved');
      }

      await db.insert(
        _table,
        {_columnAnimalId: trimmedId},
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
      return const ReturnResult.ok('Saved');
    } catch (_) {
      return const ReturnResult.fail('Could not update saved animals.');
    }
  }
}
