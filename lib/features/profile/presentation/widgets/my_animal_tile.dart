import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/my_animal_item.dart';
import 'my_animal_photo.dart';

/// One row of the owner's "My animals" list.
/// Pass onDelete (Day 4, with MyConfirmationDialog) to show a delete button.
class MyAnimalTile extends StatelessWidget {
  const MyAnimalTile({
    super.key,
    required this.item,
    this.onTap,
    this.onDelete,
    this.onEdit,
  });

  final VoidCallback? onEdit;

  final MyAnimalItem item;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final subtitle = [
      item.species,
      item.ageLabel,
      if (item.isUrgent) AppLocalizations.of(context)!.tr_urgent,
    ].where((s) => s.isNotEmpty).join(' · ');

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(width: 56, height: 56, child: MyAnimalPhoto(id: item.id)),
        ),
        title: Text(
          item.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: onDelete != null
            ? Row(mainAxisSize: MainAxisSize.min, children: [
                if (onEdit != null)
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: onEdit,
                  ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: onDelete,
                ),
              ])
            : Text(item.status),
      ),
    );
  }
}