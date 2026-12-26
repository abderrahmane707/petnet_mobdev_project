import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/photo_upload_service.dart';
import 'package:petnet_mobdev_project/core/services/thumbnail_service.dart';
import 'dart:io';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';

/// Cloud first, then SQLite. Nothing is ever hard-deleted from `animals`.
class ListingCloud {
  final _db = FirebaseFirestore.instance;
  static const _wait = Duration(seconds: 15);

  DocumentReference<Map<String, dynamic>> _doc(String id) =>
      _db.collection(CloudPaths.animals).doc(id);

  Future<void> _local(String id, Map<String, Object?> values) async {
    final db = await DbHelper.instance.database;
    await db.update('animals', values, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> _deletePhotos(String id, int count) async {
    for (var i = 0; i < count; i++) {
      await _db
          .collection(CloudPaths.animalPhotos)
          .doc('${id}_$i')
          .delete()
          .timeout(_wait);
    }
  }

  Future<int> _photoCount(String id) async {
    final snap = await _doc(id).get().timeout(_wait);
    return (snap.data()?[CloudPaths.photoCount] as num?)?.toInt() ?? 0;
  }

  Future<ReturnResult> _run(String ok, Future<void> Function() action) async {
    try {
      await action();
      return ReturnResult.ok(ok);
    } catch (e) {
      return ReturnResult.fail('Check your connection and try again ($e)');
    }
  }

  Future<void> _set(String id, Map<String, Object?> cloud) => _doc(id).update({
        ...cloud,
        CloudPaths.updatedAt: FieldValue.serverTimestamp(),
      }).timeout(_wait);

  Future<ReturnResult> softDelete(String id) =>
      _run('Animal deleted', () async {
        final count = await _photoCount(id);
        await _set(id, {CloudPaths.status: 'deleted'});
        await _deletePhotos(id, count);
      });

  Future<ReturnResult> markAdopted(String id) =>
      _run('Marked as adopted', () async {
        await _set(id, {CloudPaths.status: 'adopted'});
        await _local(id, {'status': 'adopted'});
      });

  /// [photos] empty means: keep the current photos.
  Future<ReturnResult> edit(
    String id, {
    required String name,
    required String age,
    required String notes,
    List<String> photos = const [],
  }) =>
      _run('Listing updated', () async {
        final cloud = <String, Object?>{
          CloudPaths.name: name,
          CloudPaths.ageLabel: age,
          CloudPaths.story: notes,
          CloudPaths.temperament: notes,
        };
        final local = <String, Object?>{
          'name': name,
          'age_label': age,
          'story': notes,
          'temperament': notes,
        };
        if (photos.isNotEmpty) {
          // Photo documents cannot be updated (rules): delete, then create.
          final thumb = await buildThumbnail(await File(photos.first).readAsBytes());
          await _deletePhotos(id, await _photoCount(id));
          final count = await PhotoUploadService().uploadAnimalPhotos(
            animalId: id,
            ownerId: FirebaseAuth.instance.currentUser!.uid,
            localPaths: photos,
          );
          cloud[CloudPaths.photoCount] = count;
          cloud[CloudPaths.thumb] = Blob(thumb);
          local.addAll({'photo_count': count, 'thumb': thumb, 'image': photos.first});
        }
        await _set(id, cloud);
        await _local(id, local);
      });
}