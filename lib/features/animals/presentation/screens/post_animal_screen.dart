import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/services/image_storage_service.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_text_field.dart';
import 'package:petnet_mobdev_project/core/widgets/app_chip.dart';
import 'package:petnet_mobdev_project/core/widgets/coming_soon.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/my_animals_repository.dart';
import 'package:petnet_mobdev_project/features/profile/logic/my_animals_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'listing_published_screen.dart';
import 'owner_limit_sheet.dart';

class PostAnimalScreen extends StatefulWidget {
  const PostAnimalScreen({super.key});

  @override
  State<PostAnimalScreen> createState() => _PostAnimalScreenState();
}

class _PostAnimalScreenState extends State<PostAnimalScreen> {
  static const int _maxPhotos = 3;

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final notesController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _submitted = false;
  bool _posted = false;

  /// Permanent paths of the photos copied into the app documents folder.
  final List<String> _photos = [];

  String selectedSpecies = 'Cat';
  String selectedSex = 'Male';
  String selectedSize = 'Small';
  String selectedVaccination = 'Vaccinated';

  static const _bg = Color(0xFFF7EBDD);
  static const _brown = Color(0xFF4B2A1B);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final count = context.read<MyAnimalsCubit>().state.items.length;
      if (count >= MyAnimalsRepository.ownerLimit) {
        showOwnerLimitSheet(context);
      }
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    notesController.dispose();

    // Left without posting: do not keep orphan photo files.
    if (!_posted) {
      for (final path in _photos) {
        ImageStorageService.delete(path);
      }
    }

    super.dispose();
  }

  Future<void> _onPhotoTap(int index) async {
    if (index < _photos.length) {
      final removed = _photos[index];
      setState(() => _photos.removeAt(index));
      await ImageStorageService.delete(removed);
      return;
    }
    if (_photos.length >= _maxPhotos) return;

    final messenger = ScaffoldMessenger.of(context);
    try {
      final path = await ImageStorageService.pickFromGallery();
      if (path != null && mounted) setState(() => _photos.add(path));
    } catch (_) {
      MySnackBar.showOn(messenger, 'Could not open the gallery', isError: true);
    }
  }

  /// Called by MyProgressButton: spinner, no double tap, snackbar from result.
  Future<ReturnResult> _submit() async {
    if (!_submitted) setState(() => _submitted = true);
    if (!(_formKey.currentState?.validate() ?? false)) {
      return const ReturnResult.fail('Please fix the highlighted fields');
    }
    if (_photos.isEmpty) {
      return const ReturnResult.fail('Add at least one photo');
    }

    final myAnimals = context.read<MyAnimalsCubit>();
    final animalsCubit = context.read<AnimalsCubit>();
    final user = context.read<ProfileCubit>().state.user;
    final navigator = Navigator.of(context);

    final animal = Animal(
      id: 'posted_${DateTime.now().millisecondsSinceEpoch}',
      name: nameController.text.trim(),
      species: selectedSpecies,
      sex: selectedSex,
      size: selectedSize,
      ageLabel: ageController.text.trim(),
      distanceKm: 1,
      image: _photos.first,
      // Empty: the repository fills it with the owner's name.
      shelterName: (user.role == 'shelter' && user.orgName.isNotEmpty)
          ? user.orgName
          : '',
      location: user.wilaya,
      health: selectedVaccination,
      temperament: notesController.text.trim(),
      story: notesController.text.trim(),
    );

    final result = await myAnimals.add(animal);

    if (result.state && mounted) {
      _posted = true;
      animalsCubit.load(); // Home and Search show it without a restart
      navigator.pushReplacement(
        MaterialPageRoute(
          builder: (_) => ListingPublishedScreen(animal: animal),
        ),
      );
    }
    return result;
  }

  Widget _label(ThemeData theme, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: theme.textTheme.titleSmall),
    );
  }

  Widget _chipGroup(
    List<String> options,
    String selected,
    ValueChanged<String> onSelect,
  ) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((o) {
        return AppChip(
          label: o,
          selected: selected == o,
          onTap: () {
            setState(() {
              onSelect(o);
            });
          },
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final used = context.watch<MyAnimalsCubit>().state.items.length;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        foregroundColor: _brown,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: RoundIconButton(
            icon: Icons.chevron_left,
            onTap: () => Navigator.maybePop(context),
          ),
        ),
        title: Text(
          'Post an animal',
          style: theme.textTheme.titleLarge?.copyWith(color: _brown),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => comingSoon(context, 'Save draft'),
            child: const Text('Save draft'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Form(
          key: _formKey,
          autovalidateMode: _submitted
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Help the right family get to know them.',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.pets,
                            size: 12, color: AppColors.primary),
                        const SizedBox(width: 4),
                        Text(
                          '$used of ${MyAnimalsRepository.ownerLimit} used',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              SizedBox(
                height: 110,
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: _photoBox(context, 0, main: true),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          Expanded(child: _photoBox(context, 1)),
                          const SizedBox(height: 10),
                          Expanded(child: _photoBox(context, 2)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              CustomTextField(
                label: "Animal's name",
                hint: 'e.g. Rami',
                controller: nameController,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? "Enter the animal's name"
                    : null,
              ),

              const SizedBox(height: 14),

              _label(theme, 'Species'),
              _chipGroup(
                ['Cat', 'Dog', 'Bird', 'Rabbit', 'Other'],
                selectedSpecies,
                (v) => selectedSpecies = v,
              ),

              const SizedBox(height: 14),

              CustomTextField(
                label: 'Age',
                hint: 'Example: 2 years',
                controller: ageController,
                validator: (v) {
                  final text = (v ?? '').trim();
                  if (text.isEmpty) return 'Enter the age';
                  final valid = RegExp(
                    r'^\d{1,2}(\.\d)?\s*(month|months|year|years)$',
                    caseSensitive: false,
                  ).hasMatch(text);
                  return valid
                      ? null
                      : 'Use a format like "2 years" or "8 months"';
                },
              ),

              const SizedBox(height: 14),

              _label(theme, 'Sex'),
              _chipGroup(
                ['Male', 'Female', 'Unknown'],
                selectedSex,
                (v) => selectedSex = v,
              ),

              const SizedBox(height: 14),

              _label(theme, 'Size'),
              _chipGroup(
                ['Small', 'Medium', 'Large'],
                selectedSize,
                (v) => selectedSize = v,
              ),

              const SizedBox(height: 14),

              _label(theme, 'Vaccination'),
              _chipGroup(
                ['Vaccinated', 'Not vaccinated', 'Unknown'],
                selectedVaccination,
                (v) => selectedVaccination = v,
              ),

              const SizedBox(height: 14),

              _label(theme, 'Additional information'),

              TextField(
                controller: notesController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Describe the animal and its personality...',
                  hintStyle: theme.textTheme.bodyMedium
                      ?.copyWith(color: AppColors.textHint),
                  filled: true,
                  fillColor: AppColors.surface,
                  contentPadding: const EdgeInsets.all(14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppColors.primary),
                  ),
                ),
              ),

              const SizedBox(height: 26),

              MyProgressButton(label: 'Post animal', onPressed: _submit),

              const SizedBox(height: 12),

              CustomButton(
                label: 'Cancel',
                kind: ButtonKind.secondary,
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _photoBox(
    BuildContext context,
    int index, {
    bool main = false,
  }) {
    final theme = Theme.of(context);
    final filled = index < _photos.length;

    return GestureDetector(
      onTap: () => _onPhotoTap(index),
      child: Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: main ? AppColors.surface : const Color(0xFFEBDCC8),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: filled
            ? Stack(
                fit: StackFit.expand,
                children: [
                  Image(
                    image: ImageStorageService.provider(_photos[index]),
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        const Icon(Icons.broken_image_outlined),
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
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    main ? Icons.camera_alt_outlined : Icons.add,
                    size: main ? 26 : 20,
                    color: AppColors.primary,
                  ),
                  if (main) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Add photos',
                      style: theme.textTheme.labelMedium
                          ?.copyWith(color: AppColors.primary),
                    ),
                    Text('Up to $_maxPhotos', style: theme.textTheme.labelSmall),
                  ],
                ],
              ),
      ),
    );
  }
}