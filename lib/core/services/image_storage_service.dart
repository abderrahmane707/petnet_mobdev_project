import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Picks a photo from the gallery and copies it into the app documents folder,
/// so the path stays valid after the app is closed. Static: never register it
/// in GetIt, just call ImageStorageService.pickFromGallery().
class ImageStorageService {
  ImageStorageService._();

  static const String _folderName = 'animal_photos';
  static final ImagePicker _picker = ImagePicker();

  /// Returns the permanent path of the copied photo, or null if cancelled.
  static Future<String?> pickFromGallery() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1000,
      imageQuality: 80,
    );
    if (picked == null) return null;

    final documents = await getApplicationDocumentsDirectory();
    final folder = Directory(p.join(documents.path, _folderName));
    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }

    final fileName =
        'animal_${DateTime.now().microsecondsSinceEpoch}${p.extension(picked.path)}';
    final saved = await File(picked.path).copy(p.join(folder.path, fileName));
    return saved.path;
  }

  /// Deletes a photo previously copied by pickFromGallery.
  /// Does nothing for asset images or files outside our folder.
  static Future<void> delete(String path) async {
    if (!path.contains(_folderName)) return;
    try {
      final file = File(path);
      if (await file.exists()) await file.delete();
    } catch (_) {
      // Best effort: a leftover file is harmless.
    }
  }

  /// Works for seed images (assets/...) and for picked photos (file paths).
  static ImageProvider provider(String path) {
    if (path.startsWith('assets/')) return AssetImage(path);
    return FileImage(File(path));
  }
}