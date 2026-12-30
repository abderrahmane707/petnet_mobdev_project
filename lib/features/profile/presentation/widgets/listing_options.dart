import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/image_storage_service.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/listing_cloud.dart';
import 'package:petnet_mobdev_project/features/profile/logic/my_animals_cubit.dart';

/// Bottom sheet behind the pencil: Edit listing or Mark adopted.
Future<void> showListingOptions(BuildContext context, String id) async {
  final myAnimals = context.read<MyAnimalsCubit>();
  final animals = context.read<AnimalsCubit>();
  final messenger = ScaffoldMessenger.of(context);
  final choice = await showModalBottomSheet<String>(
    context: context,
    builder: (sheet) => SafeArea(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ListTile(
          leading: const Icon(Icons.edit_outlined),
          title: Text(AppLocalizations.of(context)!.tr_edit_listing),
          onTap: () => Navigator.pop(sheet, 'edit'),
        ),
        ListTile(
          leading: const Icon(Icons.check_circle_outline),
          title: Text(AppLocalizations.of(context)!.tr_mark_adopted),
          onTap: () => Navigator.pop(sheet, 'adopted'),
        ),
      ]),
    ),
  );
  if (choice == null || !context.mounted) return;
  if (choice == 'edit') {
    final db = await DbHelper.instance.database;
    final rows = await db.query('animals', where: 'id = ?', whereArgs: [id]);
    if (rows.isEmpty || !context.mounted) return;
    await Navigator.push(context,
        MaterialPageRoute(builder: (_) => EditListingScreen(row: rows.first)));
  } else {
    final result = await ListingCloud().markAdopted(id);
    MySnackBar.showOn(messenger, result.message, isError: !result.state);
  }
  await myAnimals.load();
  await animals.load();
}

class EditListingScreen extends StatefulWidget {
  const EditListingScreen({super.key, required this.row});
  final Map<String, Object?> row;

  @override
  State<EditListingScreen> createState() => _EditListingScreenState();
}

class _EditListingScreenState extends State<EditListingScreen> {
  late final _name = TextEditingController(text: '${widget.row['name'] ?? ''}');
  late final _age =
      TextEditingController(text: '${widget.row['age_label'] ?? ''}');
  late final _notes =
      TextEditingController(text: '${widget.row['story'] ?? ''}');
  final List<String> _photos = [];

  @override
  void dispose() {
    _name.dispose();
    _age.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<ReturnResult> _save() async {
    final navigator = Navigator.of(context);
    final validAge = RegExp(r'^\d{1,2}(\.\d)?\s*(month|months|year|years)$',
            caseSensitive: false)
        .hasMatch(_age.text.trim());
    if (_name.text.trim().isEmpty || !validAge) {
      return const ReturnResult.fail('Enter a name and an age like "2 years"');
    }
    final result = await ListingCloud().edit(
      widget.row['id'] as String,
      name: _name.text.trim(),
      age: _age.text.trim(),
      notes: _notes.text.trim(),
      photos: _photos,
    );
    if (result.state && mounted) navigator.pop();
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.tr_edit_listing)),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        TextField(
            controller: _name,
            decoration: InputDecoration(labelText: AppLocalizations.of(context)!.tr_f_name)),
        TextField(
            controller: _age,
            decoration: InputDecoration(labelText: AppLocalizations.of(context)!.tr_f_age)),
        TextField(
            controller: _notes,
            maxLines: 4,
            decoration: InputDecoration(labelText: AppLocalizations.of(context)!.tr_f_notes)),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          icon: const Icon(Icons.photo_library_outlined),
          label: Text(_photos.isEmpty
              ? AppLocalizations.of(context)!.tr_replace
              : AppLocalizations.of(context)!.tr_new_photos(_photos.length)),
          onPressed: () async {
            if (_photos.length >= 3) return;
            final path = await ImageStorageService.pickFromGallery();
            if (path != null && mounted) setState(() => _photos.add(path));
          },
        ),
        const SizedBox(height: 20),
        MyProgressButton(label: AppLocalizations.of(context)!.tr_save, onPressed: _save),
      ]),
    );
  }
}