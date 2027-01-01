import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/photo_upload_service.dart';
import 'package:petnet_mobdev_project/core/services/thumbnail_service.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_logic.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';
import 'package:sqflite/sqflite.dart';

export 'package:petnet_mobdev_project/features/animals/data/animals_logic.dart'
    show AnimalSort;

class AnimalsRepository {
  static const _table = 'animals';
  static const String _stableOrderBy = 'name COLLATE NOCASE ASC';
  final _photoUploadService = PhotoUploadService();

  /// Set by [postToCloud], written locally by [saveCloudFields].
  Map<String, Object?>? _cloudFields;

  static String newId() => 'a_${DateTime.now().microsecondsSinceEpoch}';

  Future<List<Animal>> getAll({
    AnimalSort sort = AnimalSort.nearest,
    String? userWilaya,
  }) async {
    final db = await DbHelper.instance.database;
    final resolvedWilaya = await _resolveUserWilaya(userWilaya);
    final rows = await db.query(
      _table,
      where: '(status IS NULL OR status != ?)',
      whereArgs: [AnimalStatus.deleted.name],
      orderBy: _stableOrderBy,
    );
    return withComputedDistancesAndSort(
      rows.map(Animal.fromMap),
      resolvedWilaya,
      sort,
    );
  }

  Future<List<Animal>> search({
    String query = '',
    SearchFilters? filters,
    AnimalSort sort = AnimalSort.nearest,
    String? userWilaya,
  }) async {
    final db = await DbHelper.instance.database;
    final resolvedWilaya = await _resolveUserWilaya(userWilaya);
    final where = <String>['(status IS NULL OR status != ?)'];
    final args = <Object?>[AnimalStatus.deleted.name];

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
      orderBy: _stableOrderBy,
    );
    final animals = rows.map(Animal.fromMap);
    final filtered = (filters != null && filters.hasAgeFilter)
        ? animals.where(filters.matchesAge)
        : animals;
    return withComputedDistancesAndSort(
      filtered,
      resolvedWilaya,
      sort,
    );
  }

  Future<Animal?> getById(String id, {String? userWilaya}) async {
    final db = await DbHelper.instance.database;
    final resolvedWilaya = await _resolveUserWilaya(userWilaya);
    final rows = await db.query(
      _table,
      where: 'id = ? AND (status IS NULL OR status != ?)',
      whereArgs: [id, AnimalStatus.deleted.name],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return withComputedDistance(Animal.fromMap(rows.first), resolvedWilaya);
  }

  Future<ReturnResult> insert(Animal animal) async {
    if (animal.name.trim().isEmpty) {
      return const ReturnResult.fail(
        'Please enter the animal name.',
        code: 'animal_name',
      );
    }
    if (animal.species.trim().isEmpty) {
      return const ReturnResult.fail(
        'Please choose a species.',
        code: 'species_required',
      );
    }
    if (animal.ageLabel.trim().isEmpty) {
      return const ReturnResult.fail(
        'Please enter an age.',
        code: 'age_required',
      );
    }
    if (animal.distanceKm < 0) {
      return const ReturnResult.fail(
        'Distance cannot be negative.',
        code: 'distance_negative',
      );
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
      return const ReturnResult.fail(
        'Could not post animal.',
        code: 'post_fail',
      );
    }
  }

  /// Day 2 (Task B3): Uploads photos + animal document to Firestore,
  /// using Member A's Animal.toCloudMap(serverTimestamps: true).
  Future<ReturnResult> postToCloud({
    required Animal animal,
    required List<String> localPhotoPaths,
    String? ownerName,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      return const ReturnResult.fail(
        'Please sign in to post an animal.',
        code: 'signin_post',
      );
    }
    if (localPhotoPaths.isEmpty) {
      return const ReturnResult.fail(
        'Please add at least one photo.',
        code: 'photo',
      );
    }

    try {
      // 1. Upload up to 3 full photos to animal_photos/{animalId}_{n}
      final uploadedCount = await _photoUploadService.uploadAnimalPhotos(
        animalId: animal.id,
        ownerId: uid,
        localPaths: localPhotoPaths,
      );

      // 2. Resize the first photo into a small thumbnail
      final thumbBytes = await buildThumbnail(
        await File(localPhotoPaths.first).readAsBytes(),
      );

      // 3. Build Firestore payload using Member A's helper
      final cloudMap = animal.toCloudMap(serverTimestamps: true);
      cloudMap[CloudPaths.ownerId] = uid;
      if (ownerName != null && ownerName.trim().isNotEmpty) {
        cloudMap[CloudPaths.ownerName] = ownerName.trim();
      }
      cloudMap[CloudPaths.location] = animal.location;
      if (animal.shelterName.isEmpty && ownerName != null) {
        cloudMap[CloudPaths.shelterName] = ownerName.trim();
      }
      cloudMap[CloudPaths.photoCount] = uploadedCount;
      cloudMap[CloudPaths.thumb] = Blob(thumbBytes);

      // 4. Write animals/{id} document
      await FirebaseFirestore.instance
          .collection(CloudPaths.animals)
          .doc(animal.id)
          .set(cloudMap);

      // 5. Keep the cloud values until the local row exists
      _cloudFields = {
        'owner_id': uid,
        if (ownerName != null && ownerName.trim().isNotEmpty)
          'owner_name': ownerName.trim(),
        'wilaya': animal.wilaya,
        'photo_count': uploadedCount,
        'thumb': thumbBytes,
        'cover_state': 'synced',
      };

      return const ReturnResult.ok('Animal published to cloud');
    } catch (e) {
      return ReturnResult.fail('Cloud upload failed: $e', code: 'post_fail');
    }
  }

  /// Call after the local row has been inserted.
  Future<void> saveCloudFields(String animalId) async {
    final fields = _cloudFields;
    if (fields == null) return;
    final db = await DbHelper.instance.database;
    await db.update(_table, fields, where: 'id = ?', whereArgs: [animalId]);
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
        return const ReturnResult.fail(
          'Animal not found.',
          code: 'not_found',
        );
      }
      return const ReturnResult.ok('Animal deleted');
    } catch (_) {
      return const ReturnResult.fail(
        'Could not delete animal.',
        code: 'delete_fail',
      );
    }
  }

  Future<String?> _resolveUserWilaya(String? override) async {
    if (override != null) {
      final trimmed = override.trim();
      return trimmed.isEmpty ? null : trimmed;
    }
    try {
      final repo = GetIt.I.isRegistered<ProfileRepository>()
          ? GetIt.I<ProfileRepository>()
          : ProfileRepository();
      final user = await repo.current();
      final wilaya = user?.wilaya.trim();
      return (wilaya == null || wilaya.isEmpty) ? null : wilaya;
    } catch (_) {
      return null;
    }
  }
}