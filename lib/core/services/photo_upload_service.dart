import 'dart:io';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';

class PhotoUploadService {
  static const int maxFullPhotoBytes = 300 * 1024; // 300 KB
  static const int maxThumbBytes = 30 * 1024;      // ~30 KB
  static const int maxPhotos = 3;                  // D7 contract

  /// Reads a picked image file and checks the 300 KB Firestore cap.
  Future<Uint8List> readAndValidatePhoto(String path) async {
    final bytes = await File(path).readAsBytes();
    if (bytes.length > maxFullPhotoBytes) {
      throw Exception(
        'Photo is ${(bytes.length / 1024).round()} KB (max 300 KB). '
        'Pick a smaller photo or lower quality.',
      );
    }
    return bytes;
  }

  /// Uploads up to 3 full photos into animal_photos/{animalId}_{n}.
  Future<int> uploadAnimalPhotos({
    required String animalId,
    required String ownerId,
    required List<String> localPaths,
  }) async {
    final db = FirebaseFirestore.instance;
    final limited = localPaths.take(maxPhotos).toList();
    final batch = db.batch();

    for (var i = 0; i < limited.length; i++) {
      final bytes = await readAndValidatePhoto(limited[i]);
      final ref = db.collection(CloudPaths.animalPhotos).doc('${animalId}_$i');
      batch.set(ref, {
        CloudPaths.animalId: animalId,
        CloudPaths.ownerId: ownerId,
        CloudPaths.index: i,
        CloudPaths.data: Blob(bytes),
      });
    }

    await batch.commit();
    return limited.length;
  }

  /// Convenience picker configured for PetNet's Day 2 limits (maxWidth 800, quality 60).
  Future<XFile?> pickCompressedPhoto() {
    return ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      imageQuality: 60,
    );
  }
}