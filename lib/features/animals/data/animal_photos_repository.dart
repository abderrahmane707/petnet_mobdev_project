import 'dart:io';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';

// TODO(CloudPaths): add a helper for animal photo document IDs
// (e.g. `static String animalPhotoDocId(String animalId, int index)`).
String _photoDocId(String animalId, int index) => '${animalId}_$index';

/// Result of loading an animal's cached/downloaded full photos.
class AnimalPhotos {
  final List<String> paths;
  final bool complete;

  const AnimalPhotos({
    required this.paths,
    required this.complete,
  });
}

/// Downloads full animal photos from Firestore on demand and caches them in
/// `<app documents>/animal_cache/<animalId>_<n>.jpg` (separate from the
/// teammate's `animal_photos` folder used for locally picked photos).
class AnimalPhotosRepository {
  static const String _cacheFolderName = 'animal_cache';

  final FirebaseFirestore? _firestore;

  AnimalPhotosRepository({FirebaseFirestore? firestore})
      : _firestore = firestore;

  Future<Directory> _cacheDir() async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(docs.path, _cacheFolderName));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  /// Returns locally cached photo paths sorted by index `n`. If fewer than
  /// [animal.photoCount] exist locally, downloads the missing documents from
  /// `animal_photos/{animalId}_{n}` (0-based index) and writes them to cache.
  ///
  /// Never throws: on any error (e.g. offline), returns whatever is already
  /// cached with `complete: false`.
  Future<AnimalPhotos> load(Animal animal) async {
    final byIndex = <int, String>{};
    var complete = true;

    try {
      final dir = await _cacheDir();
      final existing = await _listCachedByIndex(dir, animal.id);
      byIndex.addAll(existing);

      if (animal.photoCount <= 0) {
        return AnimalPhotos(paths: _sortedPaths(byIndex), complete: true);
      }

      final missing = <int>[];
      for (var n = 0; n < animal.photoCount; n++) {
        final file = File(p.join(dir.path, '${animal.id}_$n.jpg'));
        if (await file.exists() && await file.length() > 0) {
          byIndex[n] = file.path;
        } else {
          missing.add(n);
        }
      }

      if (missing.isEmpty) {
        return AnimalPhotos(paths: _sortedPaths(byIndex), complete: true);
      }

      final db = _firestore ?? FirebaseFirestore.instance;
      for (final n in missing) {
        try {
          final snap = await db
              .collection(CloudPaths.animalPhotos)
              .doc(_photoDocId(animal.id, n))
              .get();
          final bytes = _extractBytes(snap.data()?[CloudPaths.data]);
          if (bytes == null || bytes.isEmpty) {
            complete = false;
            continue;
          }
          final file = File(p.join(dir.path, '${animal.id}_$n.jpg'));
          await file.writeAsBytes(bytes, flush: true);
          byIndex[n] = file.path;
        } catch (e) {
          complete = false;
          debugPrint(
            '[sync] photos: failed to load ${_photoDocId(animal.id, n)}: $e',
          );
        }
      }

      return AnimalPhotos(
        paths: _sortedPaths(byIndex),
        complete: complete && byIndex.length >= animal.photoCount,
      );
    } catch (e) {
      debugPrint('[sync] photos: load failed for ${animal.id}: $e');
      return AnimalPhotos(paths: _sortedPaths(byIndex), complete: false);
    }
  }

  /// Deletes all cached full photo files for [animalId]. Never throws.
  Future<void> deleteCache(String animalId) async {
    if (animalId.isEmpty) return;
    try {
      final docs = await getApplicationDocumentsDirectory();
      final dir = Directory(p.join(docs.path, _cacheFolderName));
      if (!await dir.exists()) return;

      final pattern = RegExp('^${RegExp.escape(animalId)}_\\d+\\.jpg\$');
      await for (final entity in dir.list()) {
        if (entity is! File) continue;
        if (pattern.hasMatch(p.basename(entity.path))) {
          try {
            await entity.delete();
          } catch (_) {
            // Best effort.
          }
        }
      }
    } catch (e) {
      debugPrint('[sync] photos: deleteCache failed for $animalId: $e');
    }
  }

  Future<Map<int, String>> _listCachedByIndex(
    Directory dir,
    String animalId,
  ) async {
    final result = <int, String>{};
    if (animalId.isEmpty || !await dir.exists()) return result;

    final pattern = RegExp('^${RegExp.escape(animalId)}_(\\d+)\\.jpg\$');
    await for (final entity in dir.list()) {
      if (entity is! File) continue;
      final match = pattern.firstMatch(p.basename(entity.path));
      if (match == null) continue;
      final index = int.tryParse(match.group(1) ?? '');
      if (index == null) continue;
      try {
        if (await entity.length() > 0) {
          result[index] = entity.path;
        }
      } catch (_) {
        // Ignore unreadable entries.
      }
    }
    return result;
  }

  List<String> _sortedPaths(Map<int, String> byIndex) {
    final keys = byIndex.keys.toList()..sort();
    return [for (final k in keys) byIndex[k]!];
  }

  Uint8List? _extractBytes(Object? raw) {
    if (raw is Blob) return raw.bytes;
    if (raw is Uint8List) return raw;
    if (raw is List<int>) return Uint8List.fromList(raw);
    return null;
  }
}
