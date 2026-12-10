import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/services/image_storage_service.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/my_animal_item.dart';

/// One row of the owner's "My animals" list.
/// Pass onDelete (Day 4, with MyConfirmationDialog) to show a delete button.
class MyAnimalTile extends StatelessWidget {
  const MyAnimalTile({
    super.key,
    required this.item,
    this.onTap,
    this.onDelete,
  });

  final MyAnimalItem item;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final subtitle = [
      item.species,
      item.ageLabel,
      if (item.isUrgent) 'Urgent',
    ].where((s) => s.isNotEmpty).join(' · ');

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(width: 56, height: 56, child: _photo()),
        ),
        title: Text(
          item.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: onDelete != null
            ? IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: onDelete,
              )
            : Text(item.status),
      ),
    );
  }

  Widget _photo() {
    const placeholder = ColoredBox(
      color: Color(0xFFEFEFEF),
      child: Icon(Icons.pets, color: Colors.grey),
    );
    if (item.image.isEmpty) return placeholder;
    return Image(
      image: ImageStorageService.provider(item.image),
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const ColoredBox(
        color: Color(0xFFEFEFEF),
        child: Icon(Icons.broken_image_outlined, color: Colors.grey),
      ),
    );
  }
}