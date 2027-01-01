import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:petnet_mobdev_project/core/services/share_service.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/router/chat_launcher.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_state.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_age_text.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_distance_text.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_image.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/owner_avatar.dart';
import 'package:petnet_mobdev_project/features/organizations/data/organization_data.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/profile/presentation/widgets/listing_options.dart';
import 'package:petnet_mobdev_project/features/saved/logic/saved_cubit.dart';
import 'package:petnet_mobdev_project/features/settings/presentation/screens/report_listing_sheet.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/app_chip.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/core/widgets/status_badge.dart';
import 'package:petnet_mobdev_project/features/requests/data/request_rules.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/screens/adoption_request_screen.dart';
import 'package:petnet_mobdev_project/features/organizations/presentation/screens/shelter_details_screen.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Page 9 - Animal details
class AnimalDetailsScreen extends StatefulWidget {
  final Animal animal;

  const AnimalDetailsScreen({super.key, required this.animal});

  @override
  State<AnimalDetailsScreen> createState() => _AnimalDetailsScreenState();
}

class _AnimalDetailsScreenState extends State<AnimalDetailsScreen> {
  final PageController _pageController = PageController();
  Animal? _fetchedAnimal;
  List<String> _photoPaths = const [];
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final cubit = context.read<AnimalsCubit>();
      final fresh = await cubit.getAnimalById(widget.animal.id);
      if (fresh != null && mounted) {
        setState(() => _fetchedAnimal = fresh);
      }
      final loaded = await cubit.loadPhotos(fresh ?? widget.animal);
      if (!mounted) return;
      if (loaded.paths.isNotEmpty) {
        setState(() {
          _photoPaths = loaded.paths;
          if (_currentPage >= loaded.paths.length) {
            _currentPage = 0;
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _photoPlaceholder() {
    return Container(
      color: AppColors.surfaceDim,
      alignment: Alignment.center,
      child: const Icon(
        Icons.pets,
        size: 64,
        color: AppColors.brown,
      ),
    );
  }

  Animal _resolveAnimal(AnimalsState animalsState) {
    for (final a in animalsState.animals) {
      if (a.id == widget.animal.id) return a;
    }
    return _fetchedAnimal ?? widget.animal;
  }

  BadgeKind _statusKind(Animal animal) {
    if (animal.isUrgent) return BadgeKind.urgent;
    switch (animal.status) {
      case AnimalStatus.pending:
        return BadgeKind.pending;
      case AnimalStatus.adopted:
      case AnimalStatus.deleted:
        return BadgeKind.adopted;
      case AnimalStatus.available:
        return BadgeKind.available;
    }
  }

  String _storyHeading(AppLocalizations l10n, Animal animal) {
    switch (animal.sex.toLowerCase()) {
      case 'female':
        return l10n.details_story_her;
      case 'male':
        return l10n.details_story_his;
      default:
        return l10n.details_story_their;
    }
  }

  String _speciesLabel(AppLocalizations l10n, String species) =>
      switch (species.trim().toLowerCase()) {
        'cat' => l10n.post_species_cat,
        'dog' => l10n.post_species_dog,
        'bird' => l10n.post_species_bird,
        'rabbit' => l10n.post_species_rabbit,
        'other' => l10n.post_species_other,
        _ => species,
      };

  String _conditionLabel(AppLocalizations l10n, String condition) =>
      switch (condition.trim().toLowerCase()) {
        'injured' => l10n.condition_injured,
        'abandoned' => l10n.condition_abandoned,
        _ => condition,
      };

  String _sexLabel(AppLocalizations l10n, String sex) => switch (sex.toLowerCase()) {
        'male' => l10n.filters_sex_male,
        'female' => l10n.filters_sex_female,
        'unknown' => l10n.post_sex_unknown,
        _ => sex,
      };

  String _sizeLabel(AppLocalizations l10n, String size) =>
      switch (size.toLowerCase()) {
        'small' => l10n.filters_size_small,
        'medium' => l10n.filters_size_medium,
        'large' => l10n.filters_size_large,
        _ => size,
      };

  void _openShelter(Animal animal) {
    final org = organizationForShelterName(
      animal.shelterName,
      fallbackLocation: animal.location,
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ShelterDetailsScreen(
          organization: org,
          ownerId: animal.ownerId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final animalsState = context.watch<AnimalsCubit>().state;
    final a = _resolveAnimal(animalsState);
    final isSaved = context.watch<SavedCubit>().state.isSaved(a.id);
    final photoCount = _photoPaths.isEmpty ? 1 : _photoPaths.length;
    final displayPage = (_currentPage + 1).clamp(1, photoCount);

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(context, i, currentIndex: -1),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Photo header
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.xl),
                child: SizedBox(
                  height: 290,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      PageView.builder(
                        controller: _pageController,
                        itemCount: photoCount,
                        onPageChanged: (index) {
                          setState(() => _currentPage = index);
                        },
                        itemBuilder: (_, index) {
                          if (_photoPaths.isEmpty) {
                            return AnimalImage(
                              animal: a,
                              fit: BoxFit.cover,
                              iconSize: 64,
                            );
                          }
                          return Image.file(
                            File(_photoPaths[index]),
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => _photoPlaceholder(),
                          );
                        },
                      ),
                      PositionedDirectional(
                        top: 12,
                        start: 12,
                        child: RoundIconButton(
                          icon: Icons.chevron_left,
                          onTap: () => Navigator.maybePop(context),
                        ),
                      ),
                      PositionedDirectional(
                        top: 12,
                        end: 12,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _HeartToggleButton(
                              isFavorite: isSaved,
                              onTap: () async {
                                final result = await context
                                    .read<SavedCubit>()
                                    .toggle(a.id);
                                if (!context.mounted) return;
                                if (result.state) {
                                  MySnackBar.success(context, result.message);
                                } else {
                                  MySnackBar.error(context, result.message);
                                }
                              },
                            ),
                            const SizedBox(width: 8),
                            RoundIconButton(
                              icon: Icons.share_outlined,
                              onTap: () => shareAnimal(context, a),
                            ),
                            if (a.ownerId !=
                                FirebaseAuth.instance.currentUser?.uid) ...[
                              const SizedBox(width: 8),
                              RoundIconButton(
                                icon: Icons.flag_outlined,
                                onTap: () => showReportListingSheet(context,
                                    animalId: a.id),
                              ),
                            ],
                          ],
                        ),
                      ),
                      PositionedDirectional(
                        end: 12,
                        bottom: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.48),
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.camera_alt_outlined,
                                size: 14,
                                color: AppColors.white,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                '${NumberFormat.decimalPattern(Localizations.localeOf(context).toLanguageTag()).format(displayPage)} / ${NumberFormat.decimalPattern(Localizations.localeOf(context).toLanguageTag()).format(photoCount)}',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: AppColors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Name + status badge
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(a.name, style: theme.textTheme.headlineMedium),
                  ),
                  const SizedBox(width: 8),
                  if (a.condition != null) ...[
                    StatusBadge(
                      BadgeKind.condition,
                      label: _conditionLabel(l10n, a.condition!),
                    ),
                    const SizedBox(width: 6),
                  ],
                  StatusBadge(_statusKind(a)),
                ],
              ),
              if (a.breed.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(a.breed, style: theme.textTheme.bodySmall),
              ],
              const SizedBox(height: 6),

              // Location + distance
              Builder(
                builder: (context) {
                  final distance = animalDistanceText(context, a);
                  final locationLine = [
                    a.location.trim(),
                    if (distance.isNotEmpty) distance,
                  ].where((s) => s.isNotEmpty).join(' · ');
                  if (locationLine.isEmpty) return const SizedBox.shrink();
                  return Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 15,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          locationLine,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 14),

              // Attribute chips
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  AppChip(label: _speciesLabel(l10n, a.species), selected: true),
                  AppChip(label: _sexLabel(l10n, a.sex)),
                  AppChip(label: animalAgeText(context, a.ageLabel)),
                  AppChip(label: _sizeLabel(l10n, a.size)),
                ],
              ),
              const Divider(height: 28),

              // Health
              if (a.health.isNotEmpty) ...[
                _InfoSection(title: l10n.details_health, body: a.health),
                const SizedBox(height: 16),
              ],

              // Temperament
              if (a.temperament.isNotEmpty) ...[
                _InfoSection(
                  title: l10n.details_temperament,
                  body: a.temperament,
                ),
                const SizedBox(height: 16),
              ],

              // Story
              if (a.story.isNotEmpty) ...[
                _InfoSection(
                  title: _storyHeading(l10n, a),
                  body: a.story,
                ),
                const SizedBox(height: 20),
              ],

              // Shelter link card
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _openShelter(a),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                        ),
                        child: OwnerAvatar(
                          ownerId: a.ownerId,
                          fallback: Text(
                            organizationForShelterName(a.shelterName).initials,
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              a.shelterName,
                              style: theme.textTheme.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              a.location,
                              style: theme.textTheme.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.chevron_right,
                        color: AppColors.brown,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Action CTAs
              Builder(
                builder: (context) {
                  final myUid = FirebaseAuth.instance.currentUser?.uid;
                  final ownerUid = a.ownerId?.trim() ?? '';
                  final isOwner = ownerUid.isNotEmpty && ownerUid == myUid;
                  final canRequest = canSendRequestForAnimal(
                    a,
                    currentUserId: myUid,
                  );

                  if (isOwner) {
                    return CustomButton(
                      icon: Icons.edit_outlined,
                      label: l10n.details_edit,
                      onPressed: () async {
                        final cubit = context.read<AnimalsCubit>();
                        final navigator = Navigator.of(context);
                        final db = await DbHelper.instance.database;
                        final rows = await db.query(
                          'animals',
                          where: 'id = ?',
                          whereArgs: [a.id],
                          limit: 1,
                        );
                        if (rows.isEmpty || !context.mounted) return;
                        await navigator.push(
                          MaterialPageRoute(
                            builder: (_) => EditListingScreen(row: rows.first),
                          ),
                        );
                        if (mounted) {
                          await cubit.reloadQuietly();
                        }
                      },
                    );
                  }

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (canRequest) ...[
                        CustomButton(
                          label: l10n.details_send_request,
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AdoptionRequestScreen(animal: a),
                            ),
                          ),
                        ),
                        if (ownerUid.isNotEmpty) const SizedBox(height: 10),
                      ],
                      if (ownerUid.isNotEmpty)
                        CustomButton(
                          kind: ButtonKind.secondary,
                          icon: Icons.chat_bubble_outline,
                          label: l10n.details_message_owner,
                          onPressed: () {
                            final ownerName = (a.ownerName != null &&
                                    a.ownerName!.trim().isNotEmpty)
                                ? a.ownerName!.trim()
                                : a.shelterName;
                            openChatWith(
                              context,
                              peerUid: ownerUid,
                              peerName: ownerName,
                              animal: a,
                            );
                          },
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeartToggleButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onTap;

  const _HeartToggleButton({
    required this.isFavorite,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? AppColors.primary : AppColors.brown,
            size: 22,
          ),
        ),
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  final String title;
  final String body;

  const _InfoSection({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(
          body,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}