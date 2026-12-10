import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/services/image_storage_service.dart';

/// Three photo boxes. Tap an empty box to pick from the gallery, tap a filled
/// box to remove that photo. The parent keeps the list of paths.
class PhotoPickerRow extends StatelessWidget {
  const PhotoPickerRow({
    super.key,
    required this.photos,
    required this.onChanged,
  });

  static const int maxPhotos = 3;

  final List<String> photos;
  final ValueChanged<List<String>> onChanged;

  Future<void> _tap(BuildContext context, int index) async {
    if (index < photos.length) {
      final removed = photos[index];
      onChanged(List.of(photos)..removeAt(index));
      await ImageStorageService.delete(removed);
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    try {
      final path = await ImageStorageService.pickFromGallery();
      if (path != null) onChanged([...photos, path]);
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(
          content: const Text('Could not open the gallery'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < maxPhotos; i++) ...[
          Expanded(
            child: AspectRatio(
              aspectRatio: 1,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => _tap(context, i),
                child: _box(i),
              ),
            ),
          ),
          if (i < maxPhotos - 1) const SizedBox(width: 10),
        ],
      ],
    );
  }

  Widget _box(int index) {
    final border = BorderRadius.circular(12);
    if (index >= photos.length) {
      return Container(
        decoration: BoxDecoration(
          borderRadius: border,
          border: Border.all(color: Colors.grey.shade400),
          color: Colors.grey.shade100,
        ),
        child: const Center(
          child: Icon(Icons.add_a_photo_outlined, color: Colors.grey),
        ),
      );
    }
    return ClipRRect(
      borderRadius: border,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image(
            image: ImageStorageService.provider(photos[index]),
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const ColoredBox(
              color: Color(0xFFEFEFEF),
              child: Icon(Icons.broken_image_outlined),
            ),
          ),
          const Positioned(
            top: 4,
            right: 4,
            child: CircleAvatar(
              radius: 11,
              backgroundColor: Colors.black54,
              child: Icon(Icons.close, size: 14, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}