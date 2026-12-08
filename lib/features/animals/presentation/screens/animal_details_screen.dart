import 'package:flutter/material.dart';

import 'package:petnet_mobdev_project/features/organizations/data/organization_data.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/saved/data/saved_animals.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/app_chip.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/coming_soon.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/core/widgets/status_badge.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/screens/adoption_request_screen.dart';
import 'package:petnet_mobdev_project/features/organizations/presentation/screens/shelter_details_screen.dart';

/// Page 9 - Animal details
class AnimalDetailsScreen extends StatefulWidget {
  final Animal animal;

  const AnimalDetailsScreen({super.key, required this.animal});

  @override
  State<AnimalDetailsScreen> createState() => _AnimalDetailsScreenState();
}

class _AnimalDetailsScreenState extends State<AnimalDetailsScreen> {
  Animal get _animal => widget.animal;

  BadgeKind get _statusKind {
    if (_animal.isUrgent) return BadgeKind.urgent;
    switch (_animal.status) {
      case AnimalStatus.pending:
        return BadgeKind.pending;
      case AnimalStatus.adopted:
        return BadgeKind.adopted;
      case AnimalStatus.available:
        return BadgeKind.available;
    }
  }

  String get _storyHeading {
    switch (_animal.sex.toLowerCase()) {
      case 'female':
        return 'Her story';
      case 'male':
        return 'His story';
      default:
        return 'Their story';
    }
  }

  void _openShelter() {
    final org = organizationForShelterName(
      _animal.shelterName,
      fallbackLocation: _animal.location,
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ShelterDetailsScreen(organization: org),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final a = _animal;

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(context, i, currentIndex: -1),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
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
                      Image.asset(
                        a.image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: AppColors.surfaceDim,
                          child: const Icon(
                            Icons.pets,
                            size: 64,
                            color: AppColors.brown,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 12,
                        left: 12,
                        child: RoundIconButton(
                          icon: Icons.chevron_left,
                          onTap: () => Navigator.maybePop(context),
                        ),
                      ),
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListenableBuilder(
                              listenable: savedAnimals,
                              builder: (_, __) => _HeartToggleButton(
                                isFavorite: savedAnimals.isSaved(a.id),
                                onTap: () => savedAnimals.toggle(a.id),
                              ),
                            ),
                            const SizedBox(width: 8),
                            RoundIconButton(
                              icon: Icons.share_outlined,
                              onTap: () => comingSoon(context, 'Share'),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: 12,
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
                                '1/4',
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
                    StatusBadge(BadgeKind.condition, label: a.condition),
                    const SizedBox(width: 6),
                  ],
                  StatusBadge(_statusKind),
                ],
              ),
              if (a.breed.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(a.breed, style: theme.textTheme.bodySmall),
              ],
              const SizedBox(height: 6),

              // Location + distance
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 15,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      '${a.location} · ${a.distanceLabel}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Attribute chips
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  AppChip(label: a.species, selected: true),
                  AppChip(label: a.sex),
                  AppChip(label: a.ageLabel),
                  AppChip(label: a.size),
                ],
              ),
              const Divider(height: 28),

              // Health
              if (a.health.isNotEmpty) ...[
                _InfoSection(title: 'Health', body: a.health),
                const SizedBox(height: 16),
              ],

              // Temperament
              if (a.temperament.isNotEmpty) ...[
                _InfoSection(title: 'Temperament', body: a.temperament),
                const SizedBox(height: 16),
              ],

              // Story
              if (a.story.isNotEmpty) ...[
                _InfoSection(title: _storyHeading, body: a.story),
                const SizedBox(height: 20),
              ],

              // Shelter link card
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _openShelter,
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
                        child: Text(
                          organizationForShelterName(a.shelterName).initials,
                          style: theme.textTheme.titleMedium,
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

              // Request CTA
              CustomButton(
                label: 'Send a request',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AdoptionRequestScreen(animal: a),
                  ),
                ),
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