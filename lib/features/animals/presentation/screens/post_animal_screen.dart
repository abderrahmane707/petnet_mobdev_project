import 'package:petnet_mobdev_project/core/config/posting_limits.dart';
import 'package:petnet_mobdev_project/features/plans/presentation/screens/free_plan_limit_sheet.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'package:petnet_mobdev_project/core/config/plan_config.dart';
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
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_repository.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/data/notifications_repository.dart';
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
  static const int _maxPhotos = PlanConfig.maxPhotos;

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
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final myAnimals = context.read<MyAnimalsCubit>();
      await myAnimals.load();
      if (!mounted) return;
      final user = context.read<ProfileCubit>().state.user;
      final count = await MyAnimalsRepository().countMine(user.id);
      if (!mounted) return;
      if (!_allowed(user.role, count)) _showLimit(user.role);
    });
  }

  bool _allowed(String role, int activeCount) => canPost(
        role: role,
        hasPlus: context.read<SettingsCubit>().state.hasPlus,
        activeCount: activeCount,
      );

  void _showLimit(String role) {
    if (role == 'shelter') {
      showFreePlanLimitSheet(context);
    } else {
      showOwnerLimitSheet(context);
    }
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
    final l10n = AppLocalizations.of(context)!;
    try {
      final path = await ImageStorageService.pickFromGallery();
      if (path != null && mounted) setState(() => _photos.add(path));
    } catch (_) {
      MySnackBar.showOn(messenger, l10n.post_gallery_error, isError: true);
    }
  }

  /// Called by MyProgressButton: spinner, no double tap, snackbar from result.
  Future<ReturnResult> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_submitted) setState(() => _submitted = true);
    if (!(_formKey.currentState?.validate() ?? false)) {
      return ReturnResult.fail(l10n.post_fix_fields);
    }
    if (_photos.isEmpty) {
      return ReturnResult.fail(l10n.post_photo_required);
    }

    final myAnimals = context.read<MyAnimalsCubit>();
    final animalsCubit = context.read<AnimalsCubit>();
    final user = context.read<ProfileCubit>().state.user;
    final navigator = Navigator.of(context);

    // Check the limit in the database before uploading anything.
    final myCount = await MyAnimalsRepository().countMine(user.id);
    if (!mounted) return const ReturnResult.fail('');
    if (!_allowed(user.role, myCount)) {
      _showLimit(user.role);
      return ReturnResult.fail(l10n.limit_sheet_title);
    }

    final ownerDisplayName =
        (user.role == 'shelter' && user.orgName.isNotEmpty)
            ? user.orgName
            : user.name;

    final animal = Animal(
      id: 'posted_${DateTime.now().millisecondsSinceEpoch}',
      name: nameController.text.trim(),
      species: selectedSpecies,
      sex: selectedSex,
      size: selectedSize,
      ageLabel: ageController.text.trim(),
      distanceKm: 1,
      image: _photos.first,
      shelterName: (user.role == 'shelter' && user.orgName.isNotEmpty)
          ? user.orgName
          : '',
      location: user.wilaya,
      wilaya: user.wilaya,
      health: selectedVaccination,
      temperament: notesController.text.trim(),
      story: notesController.text.trim(),
    );

    // 1. Upload to Firestore FIRST so a failed photo never leaves a local orphan.
    final repository = AnimalsRepository();
    final cloudResult = await repository.postToCloud(
      animal: animal,
      localPhotoPaths: _photos,
      ownerName: ownerDisplayName,
    );
    if (!cloudResult.state) return cloudResult;

    // 2. Save locally only after cloud upload succeeds.
    final result = await myAnimals.add(animal);
    if (!result.state) return result;
    await repository.saveCloudFields(animal.id);

    // 3. Notify owner that the listing is live.
    if (user.id.isNotEmpty) {
      final notificationsRepo = GetIt.I.isRegistered<NotificationsRepository>()
          ? GetIt.I<NotificationsRepository>()
          : NotificationsRepository();
      unawaited(
        notificationsRepo.notify(
          toUid: user.id,
          kind: 'listing',
          title: 'Your listing is live',
          body: '${animal.name} is now visible on PetNet.',
          animalId: animal.id,
        ),
      );
    }

    if (mounted) {
      _posted = true;
      animalsCubit.load();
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
    Map<String, String> options,
    String selected,
    ValueChanged<String> onSelect,
  ) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.entries.map((entry) {
        return AppChip(
          label: entry.value,
          selected: selected == entry.key,
          onTap: () {
            setState(() {
              onSelect(entry.key);
            });
          },
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    // Adopted animals free their slot, so they are not counted.
    final used = context
        .watch<MyAnimalsCubit>()
        .state
        .items
        .where((a) => a.status.toLowerCase() != 'adopted')
        .length;
    final limit = activeListingLimit(
      role: context.watch<ProfileCubit>().state.user.role,
      hasPlus: context.watch<SettingsCubit>().state.hasPlus,
    );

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
          l10n.post_title,
          style: theme.textTheme.titleLarge?.copyWith(color: _brown),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => comingSoon(context, l10n.post_save_draft),
            child: Text(l10n.post_save_draft),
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
                      l10n.post_subtitle,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  if (limit != null)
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
                          l10n.post_quota_used(used, limit),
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
                      child: _photoBox(context, l10n, 0, main: true),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          Expanded(child: _photoBox(context, l10n, 1)),
                          const SizedBox(height: 10),
                          Expanded(child: _photoBox(context, l10n, 2)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              CustomTextField(
                label: l10n.post_name_label,
                hint: l10n.post_name_hint,
                controller: nameController,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? l10n.post_name_required
                    : null,
              ),
              const SizedBox(height: 14),
              _label(theme, l10n.post_species_label),
              _chipGroup(
                {
                  'Cat': l10n.post_species_cat,
                  'Dog': l10n.post_species_dog,
                  'Bird': l10n.post_species_bird,
                  'Rabbit': l10n.post_species_rabbit,
                  'Other': l10n.post_species_other,
                },
                selectedSpecies,
                (v) => selectedSpecies = v,
              ),
              const SizedBox(height: 14),
              CustomTextField(
                label: l10n.post_age_label,
                hint: l10n.post_age_hint,
                controller: ageController,
                validator: (v) {
                  final text = (v ?? '').trim();
                  if (text.isEmpty) return l10n.post_age_required;
                  final valid = RegExp(
                    r'^\d{1,2}(\.\d)?\s*(month|months|year|years)$',
                    caseSensitive: false,
                  ).hasMatch(text);
                  return valid ? null : l10n.post_age_invalid;
                },
              ),
              const SizedBox(height: 14),
              _label(theme, l10n.post_sex_label),
              _chipGroup(
                {
                  'Male': l10n.post_sex_male,
                  'Female': l10n.post_sex_female,
                  'Unknown': l10n.post_sex_unknown,
                },
                selectedSex,
                (v) => selectedSex = v,
              ),
              const SizedBox(height: 14),
              _label(theme, l10n.post_size_label),
              _chipGroup(
                {
                  'Small': l10n.post_size_small,
                  'Medium': l10n.post_size_medium,
                  'Large': l10n.post_size_large,
                },
                selectedSize,
                (v) => selectedSize = v,
              ),
              const SizedBox(height: 14),
              _label(theme, l10n.post_vaccination_label),
              _chipGroup(
                {
                  'Vaccinated': l10n.post_vaccination_yes,
                  'Not vaccinated': l10n.post_vaccination_no,
                  'Unknown': l10n.post_vaccination_unknown,
                },
                selectedVaccination,
                (v) => selectedVaccination = v,
              ),
              const SizedBox(height: 14),
              _label(theme, l10n.post_notes_label),
              TextField(
                controller: notesController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: l10n.post_notes_hint,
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
              MyProgressButton(
                label: l10n.post_submit_button,
                onPressed: _submit,
              ),
              const SizedBox(height: 12),
              CustomButton(
                label: l10n.post_cancel_button,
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
    AppLocalizations l10n,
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
                      l10n.post_add_photos,
                      style: theme.textTheme.labelMedium
                          ?.copyWith(color: AppColors.primary),
                    ),
                    Text(
                      l10n.post_up_to_photos(_maxPhotos),
                      style: theme.textTheme.labelSmall,
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
