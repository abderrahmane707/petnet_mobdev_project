import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_controller.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';

/// Removes everything the signed-in user owns. It does NOT remove the sign-in
/// account: the caller (delete account, task A7) does that afterwards.
class AccountDataService {
  final _db = FirebaseFirestore.instance;
  static const _wait = Duration(seconds: 15);

  Future<ReturnResult> deleteMyData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return const ReturnResult.fail('Please sign in first');

    // Stop listening so nothing is written back while we delete.
    await SyncController.instance.stop(clear: false);
    try {
      final user = _db.collection(CloudPaths.users).doc(uid);

      // 1. Animals: soft delete, then their photos.
      final animals = await _find(CloudPaths.animals, CloudPaths.ownerId, uid);
      for (final doc in animals) {
        await doc.reference.update({
          CloudPaths.status: 'deleted',
          CloudPaths.updatedAt: FieldValue.serverTimestamp(),
        }).timeout(_wait);
      }
      final photos =
          await _find(CloudPaths.animalPhotos, CloudPaths.ownerId, uid);
      for (final doc in photos) {
        await doc.reference.delete().timeout(_wait);
      }

      // 2. Requests I sent or received: cancelled, never deleted.
      for (final field in [CloudPaths.requesterId, CloudPaths.ownerId]) {
        for (final doc in await _find(CloudPaths.requests, field, uid)) {
          await doc.reference.update({
            CloudPaths.status: 'cancelled',
            CloudPaths.updatedAt: FieldValue.serverTimestamp(),
          }).timeout(_wait);
        }
      }

      // 3. Saved animals and notifications.
      for (final sub in [CloudPaths.savedSub, CloudPaths.notificationsSub]) {
        final snapshot =
            await user.collection(sub).get(_server).timeout(_wait);
        for (final doc in snapshot.docs) {
          await doc.reference.delete().timeout(_wait);
        }
      }

      // 4. Private document, then 5. public document (last).
      await user
          .collection(CloudPaths.privateSub)
          .doc(CloudPaths.privateAccountDoc)
          .delete()
          .timeout(_wait);
      await user.delete().timeout(_wait);

      final db = await DbHelper.instance.database;
      await db.delete('animals', where: 'owner_id = ?', whereArgs: [uid]);
      await db.delete('users', where: 'id = ?', whereArgs: [uid]);
      await SyncController.instance.stop(clear: true);
      return const ReturnResult.ok('Your data was deleted');
    } catch (e) {
      await SyncController.instance.start(uid);
      return ReturnResult.fail('Could not delete your data: $e');
    }
  }

  static const _server = GetOptions(source: Source.server);

  Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>> _find(
    String collection,
    String field,
    String uid,
  ) async {
    final snapshot = await _db
        .collection(collection)
        .where(field, isEqualTo: uid)
        .get(_server)
        .timeout(_wait);
    return snapshot.docs;
  }
}