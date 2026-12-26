import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:petnet_mobdev_project/core/services/photo_upload_service.dart';

/// Builds the small cover stored in `animals/{id}.thumb`.
/// Runs in a background isolate so the UI does not freeze.
Future<Uint8List> buildThumbnail(Uint8List source) => compute(_encode, source);

Uint8List _encode(Uint8List source) {
  final decoded = img.decodeImage(source);
  if (decoded == null) {
    throw Exception('Could not read the cover photo.');
  }
  final upright = img.bakeOrientation(decoded);

  var width = upright.width < 400 ? upright.width : 400;
  while (true) {
    final resized = img.copyResize(
      upright,
      width: width,
      interpolation: img.Interpolation.average,
    );
    for (var quality = 60; quality >= 30; quality -= 10) {
      final bytes = img.encodeJpg(resized, quality: quality);
      if (bytes.length <= PhotoUploadService.maxThumbBytes) return bytes;
    }
    // Still too big at quality 30: make the picture narrower and retry.
    width = (width * 0.8).round();
  }
}