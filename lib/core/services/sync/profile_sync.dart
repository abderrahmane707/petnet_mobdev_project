import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:path_provider/path_provider.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_listener.dart';
import 'package:petnet_mobdev_project/core/services/thumbnail_service.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/user_model.dart';

/// users/{uid} (public) and users/{uid}/private/account <-> local `users` row.
class ProfileSync extends SyncListener {
  ProfileSync._();
  static final ProfileSync instance = ProfileSync._();

  @override
  String get name => 'profile';

  DocumentReference<Map<String, dynamic>> _public(String uid) =>
      FirebaseFirestore.instance.collection(CloudPaths.users).doc(uid);

  DocumentReference<Map<String, dynamic>> _private(String uid) => _public(uid)
      .collection(CloudPaths.privateSub)
      .doc(CloudPaths.privateAccountDoc);

  @override
  Future<void> start(String uid) async {
    void onError(Object e) => log('$e');
    track(_public(uid).snapshots().listen((s) => _apply(uid, s.data(), {
          CloudPaths.name: 'name',
          CloudPaths.wilaya: 'wilaya',
          CloudPaths.orgName: 'org_name',
          CloudPaths.about: 'about',
        }), onError: onError));
    track(_private(uid).snapshots().listen((s) => _apply(uid, s.data(), {
          CloudPaths.email: 'email',
          CloudPaths.phone: 'phone',
        }), onError: onError));
  }

  Future<void> _apply(
    String uid,
    Map<String, dynamic>? data,
    Map<String, String> columns,
  ) async {
    if (data == null) return;
    try {
      final values = <String, Object?>{
        for (final e in columns.entries)
          if (data[e.key] != null) e.value: data[e.key],
      };
      final avatar = data[CloudPaths.avatar];
      if (avatar is Blob) {
        final folder = await getApplicationDocumentsDirectory();
        // A new picture gets a new file name, so Flutter does not show the old one.
        final file = File(
            '${folder.path}/avatar_${uid}_${Object.hashAll(avatar.bytes)}.jpg');
        if (!await file.exists()) await file.writeAsBytes(avatar.bytes);
        values['avatar'] = file.path;
      }
      if (values.isEmpty) return;
      final db = await DbHelper.instance.database;
      await db.update('users', values, where: 'id = ?', whereArgs: [uid]);
      notifyChanged();
    } catch (e) {
      log('apply failed: $e');
    }
  }

  /// Uploads a profile edit. Does nothing for local demo users.
  Future<void> push(UserModel user) async {
    if (FirebaseAuth.instance.currentUser?.uid != user.id) return;
    final avatar = File(user.avatar);
    final profile = <String, Object?>{
      CloudPaths.name: user.name,
      CloudPaths.wilaya: user.wilaya,
      CloudPaths.orgName: user.orgName,
      CloudPaths.about: user.about,
      if (user.role != 'adopter') CloudPaths.contactPhone: user.phone,
      if (!user.avatar.startsWith('assets/') && await avatar.exists())
        CloudPaths.avatar:
            Blob(await buildThumbnail(await avatar.readAsBytes())),
    };
    final exists = (await _public(user.id).get()).exists;
    final batch = FirebaseFirestore.instance.batch();
    if (exists) {
      batch.update(_public(user.id), profile);
    } else {
      // The document was removed: create it again. The rules require a role.
      batch.set(_public(user.id), {
        ...profile,
        CloudPaths.role: user.role,
        CloudPaths.createdAt: FieldValue.serverTimestamp(),
      });
    }
    batch.set(
      _private(user.id),
      {CloudPaths.email: user.email, CloudPaths.phone: user.phone},
      SetOptions(merge: true),
    );
    await batch.commit().timeout(const Duration(seconds: 15));
    await _renameOnAnimals(user);
  }

  /// Every animal stores a copy of its owner's name: keep the copies current.
  Future<void> _renameOnAnimals(UserModel user) async {
    final shown = (user.role == 'shelter' && user.orgName.isNotEmpty)
        ? user.orgName
        : user.name;
    final mine = await FirebaseFirestore.instance
        .collection(CloudPaths.animals)
        .where(CloudPaths.ownerId, isEqualTo: user.id)
        .get();
    final batch = FirebaseFirestore.instance.batch();
    var changed = 0;
    for (final doc in mine.docs) {
      final data = doc.data();
      if (data[CloudPaths.ownerName] == shown &&
          data[CloudPaths.shelterName] == shown) {
        continue;
      }
      batch.update(doc.reference, {
        CloudPaths.ownerName: shown,
        CloudPaths.shelterName: shown,
        // Makes the other phones' incremental sync pick up the change.
        CloudPaths.updatedAt: FieldValue.serverTimestamp(),
      });
      changed++;
    }
    if (changed > 0) {
      await batch.commit().timeout(const Duration(seconds: 15));
    }
  }

  @override
  Future<void> clearLocal() async {}
}