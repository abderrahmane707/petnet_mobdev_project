import 'dart:io';

import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';

/// Displays an animal's cover image using a safe fallback order:
/// 1. [animal.image] when non-empty (`Image.asset` for `assets/...`, otherwise
///    `Image.file`), falling through to (2) on error.
/// 2. [animal.thumb] bytes via `Image.memory` (`gaplessPlayback: true`,
///    `cacheWidth: 400`), falling through to (3) on error.
/// 3. Placeholder container in [AppColors.surfaceDim] with a paw icon.
class AnimalImage extends StatelessWidget {
  final Animal animal;
  final BoxFit fit;
  final double? width;
  final double? height;
  final double iconSize;

  const AnimalImage({
    super.key,
    required this.animal,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.iconSize = 40,
  });

  @override
  Widget build(BuildContext context) {
    final path = animal.image.trim();
    if (path.isNotEmpty) {
      if (path.startsWith('assets/')) {
        return Image.asset(
          path,
          fit: fit,
          width: width,
          height: height,
          errorBuilder: (_, _, _) => _thumbOrPlaceholder(),
        );
      }
      return Image.file(
        File(path),
        fit: fit,
        width: width,
        height: height,
        errorBuilder: (_, _, _) => _thumbOrPlaceholder(),
      );
    }
    return _thumbOrPlaceholder();
  }

  Widget _thumbOrPlaceholder() {
    final bytes = animal.thumb;
    if (bytes != null && bytes.isNotEmpty) {
      return Image.memory(
        bytes,
        fit: fit,
        width: width,
        height: height,
        gaplessPlayback: true,
        cacheWidth: 400,
        errorBuilder: (_, _, _) => _placeholder(),
      );
    }
    return _placeholder();
  }

  Widget _placeholder() {
    return Container(
      width: width,
      height: height,
      color: AppColors.surfaceDim,
      alignment: Alignment.center,
      child: Icon(
        Icons.pets,
        size: iconSize,
        color: AppColors.brown,
      ),
    );
  }
}
