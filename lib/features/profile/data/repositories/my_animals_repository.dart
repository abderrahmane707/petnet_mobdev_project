import 'package:petnet_mobdev_project/core/config/plan_config.dart';
import 'package:petnet_mobdev_project/core/config/posting_limits.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/sync/subscription_sync.dart';
import 'package:petnet_mobdev_project/core/services/image_storage_service.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:sqflite/sqflite.dart';

import '../models/my_animal_item.dart';
import 'listing_cloud.dart';

class MyAnimalsRepository {
  static const ownerLimit = PlanConfig.ownerLimit;

  static final RegExp _agePattern = RegExp(
    r'^\d{1,2}(\.\d)?\s*(month|months|year|years)$',
    caseSensitive: false,
  );

  Future<List<MyAnimalItem>> listMine(String ownerId) async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      'animals',
      where: "owner_id = ? AND IFNULL(status, '') != 'deleted'",
      whereArgs: [ownerId],
      orderBy: 'created_at DESC',
    );
    return rows.map(MyAnimalItem.fromMap).toList();
  }

  Future<int> countMine(String ownerId) async {
    final db = await DbHelper.instance.database;
    return Sqflite.firstIntValue(
          await db.rawQuery(
            "SELECT COUNT(*) FROM animals WHERE owner_id = ? "
            "AND IFNULL(status, '') NOT IN ('adopted', 'deleted')",
            [ownerId],
          ),
        ) ??
        0;
  }

  /// Second validation layer (the form is the first). Never throws.
  Future<ReturnResult> insert(
    Animal animal, {
    required String ownerId,
    String ownerName = '',
  }) async {
    if (animal.name.trim().isEmpty) {
      return const ReturnResult.fail("Enter the animal's name");
    }
    if (!_agePattern.hasMatch(animal.ageLabel.trim())) {
      return const ReturnResult.fail(
        'Use an age like "2 years" or "8 months"',
      );
    }
    if (animal.image.trim().isEmpty) {
      return const ReturnResult.fail('Add at least one photo');
    }

    try {
      final count = await countMine(ownerId);
      final db = await DbHelper.instance.database;
      final users = await db.query('users',
          columns: ['role'], where: 'id = ?', whereArgs: [ownerId], limit: 1);
      final role =
          users.isEmpty ? 'owner' : (users.first['role'] as String? ?? 'owner');
      final hasPlus = SubscriptionSync.instance.info.hasPlus;
      if (!canPost(role: role, hasPlus: hasPlus, activeCount: count)) {
        final limit = activeListingLimit(role: role, hasPlus: hasPlus);
        return ReturnResult.fail('You reached $limit animals');
      }

      final shelter = animal.shelterName.trim().isEmpty
          ? ownerName.trim()
          : animal.shelterName.trim();

      // toMap() keeps the column names in sync with the Animal model.
      final row = animal.toMap()
        ..['name'] = animal.name.trim()
        ..['age_label'] = animal.ageLabel.trim()
        ..['shelter_name'] = shelter
        ..['owner_id'] = ownerId
        ..['created_at'] = DateTime.now().millisecondsSinceEpoch;

      await db.insert(
        'animals',
        row,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return const ReturnResult.ok('Animal posted');
    } catch (_) {
      return const ReturnResult.fail('Could not post the animal');
    }
  }

  Future<ReturnResult> delete(String animalId, {required String ownerId}) async {
    try {
      final db = await DbHelper.instance.database;

      final rows = await db.query(
        'animals',
        columns: ['image'],
        where: 'id = ? AND owner_id = ?',
        whereArgs: [animalId, ownerId],
        limit: 1,
      );
      if (rows.isEmpty) return const ReturnResult.fail('Animal not found');
      final image = (rows.first['image'] as String?) ?? '';

      final cloud = await ListingCloud().softDelete(animalId);
      if (!cloud.state) return cloud;

      await db.delete(
        'animals',
        where: 'id = ? AND owner_id = ?',
        whereArgs: [animalId, ownerId],
      );
      await db.delete(
        'saved_animals',
        where: 'animal_id = ?',
        whereArgs: [animalId],
      );
      await ImageStorageService.delete(image); // only our own copied photos
      return const ReturnResult.ok('Animal deleted');
    } catch (_) {
      return const ReturnResult.fail('Could not delete the animal');
    }
  }
}