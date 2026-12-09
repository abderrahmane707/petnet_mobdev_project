import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';
import 'package:sqflite/sqflite.dart';

enum AnimalSort { nearest, farthest, name }

class AnimalsRepository {
  static const _table = 'animals';

  static String newId() => 'a_${DateTime.now().microsecondsSinceEpoch}';

  Future<List<Animal>> getAll({AnimalSort sort = AnimalSort.nearest}) async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(_table, orderBy: _orderBy(sort));
    return rows.map(Animal.fromMap).toList();
  }

  Future<List<Animal>> search({
    String query = '',
    SearchFilters? filters,
    AnimalSort sort = AnimalSort.nearest,
  }) async {
    final db = await DbHelper.instance.database;
    final where = <String>[];
    final args = <Object?>[];

    final q1 = query.trim();
    final q2 = filters?.query.trim() ?? '';
    final queries = <String>[
      if (q1.isNotEmpty) q1,
      if (q2.isNotEmpty && q2.toLowerCase() != q1.toLowerCase()) q2,
    ];
    for (final q in queries) {
      where.add('(name LIKE ? OR species LIKE ? OR breed LIKE ?)');
      final pattern = '%$q%';
      args.addAll([pattern, pattern, pattern]);
    }

    final species = filters?.species;
    if (species != null && species != 'All') {
      switch (species) {
        case 'Dogs':
          where.add('species = ?');
          args.add('Dog');
        case 'Cats':
          where.add('species = ?');
          args.add('Cat');
        case 'Birds':
          where.add('species = ?');
          args.add('Bird');
        case 'Rabbits':
          where.add('species = ?');
          args.add('Rabbit');
        case 'Other':
          where.add('species NOT IN (?, ?, ?, ?)');
          args.addAll(['Dog', 'Cat', 'Bird', 'Rabbit']);
      }
    }

    final sex = filters?.sex;
    if (sex != null && sex != 'Any' && sex.trim().isNotEmpty) {
      where.add('LOWER(sex) = ?');
      args.add(sex.trim().toLowerCase());
    }

    final rows = await db.query(
      _table,
      where: where.isEmpty ? null : where.join(' AND '),
      whereArgs: args.isEmpty ? null : args,
      orderBy: _orderBy(sort),
    );
    return rows.map(Animal.fromMap).toList();
  }

  Future<Animal?> getById(String id) async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      _table,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return Animal.fromMap(rows.first);
  }

  Future<ReturnResult> insert(Animal animal) async {
    if (animal.name.trim().isEmpty) {
      return const ReturnResult.fail('Please enter the animal name.');
    }
    if (animal.species.trim().isEmpty) {
      return const ReturnResult.fail('Please choose a species.');
    }
    if (animal.ageLabel.trim().isEmpty) {
      return const ReturnResult.fail('Please enter an age.');
    }
    if (animal.distanceKm < 0) {
      return const ReturnResult.fail('Distance cannot be negative.');
    }

    try {
      final db = await DbHelper.instance.database;
      final data = animal.toMap();
      data['created_at'] ??= DateTime.now().millisecondsSinceEpoch;
      await db.insert(
        _table,
        data,
        conflictAlgorithm: ConflictAlgorithm.fail,
      );
      return const ReturnResult.ok('Animal posted');
    } catch (_) {
      return const ReturnResult.fail('Could not post animal.');
    }
  }

  Future<ReturnResult> delete(String id) async {
    try {
      final db = await DbHelper.instance.database;
      final count = await db.delete(
        _table,
        where: 'id = ?',
        whereArgs: [id],
      );
      if (count == 0) {
        return const ReturnResult.fail('Animal not found.');
      }
      return const ReturnResult.ok('Animal deleted');
    } catch (_) {
      return const ReturnResult.fail('Could not delete animal.');
    }
  }

  String _orderBy(AnimalSort sort) {
    switch (sort) {
      case AnimalSort.nearest:
        return 'distance_km ASC';
      case AnimalSort.farthest:
        return 'distance_km DESC';
      case AnimalSort.name:
        return 'name COLLATE NOCASE ASC';
    }
  }
}
