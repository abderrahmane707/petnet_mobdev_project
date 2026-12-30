import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Opens the system share sheet with a short text about [animal].
Future<void> shareAnimal(BuildContext context, Animal animal) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final wilaya = animal.wilaya?.trim() ?? '';
  final text = [
    l10n.share_animal_text(animal.name),
    if (wilaya.isNotEmpty) '📍 $wilaya',
  ].join('\n');

  try {
    await SharePlus.instance.share(ShareParams(text: text));
  } catch (e) {
    debugPrint('[share] failed: $e');
    messenger.showSnackBar(SnackBar(content: Text(l10n.share_failed)));
  }
}
