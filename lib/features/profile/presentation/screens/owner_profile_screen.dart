import 'package:petnet_mobdev_project/core/utils/message_translator.dart';
import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/widgets/state_views.dart';
import 'package:petnet_mobdev_project/core/services/image_storage_service.dart';
import 'package:petnet_mobdev_project/features/profile/presentation/widgets/my_animal_photo.dart';
import 'package:petnet_mobdev_project/features/profile/presentation/widgets/listing_options.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/my_confirmation_dialog.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/core/widgets/status_badge.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/post_animal_screen.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/my_animal_item.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/my_animals_repository.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/listing_stats.dart';
import 'package:petnet_mobdev_project/features/profile/logic/my_animals_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/my_animals_state.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_state.dart';
import 'package:petnet_mobdev_project/features/saved/logic/saved_cubit.dart';
import 'edit_profile_screen.dart';
import 'package:petnet_mobdev_project/features/settings/presentation/screens/settings_screen.dart';

class OwnerProfileScreen extends StatefulWidget {
  const OwnerProfileScreen({super.key});

  static const _bg = Color(0xFFF7EBDD);
  static const _brown = Color(0xFF4B2A1B);
  static const _segmentBg = Color(0xFFEBDCC8);

  @override
  State<OwnerProfileScreen> createState() => _OwnerProfileScreenState();
}

class _OwnerProfileScreenState extends State<OwnerProfileScreen> {
  static const _bg = OwnerProfileScreen._bg;
  static const _brown = OwnerProfileScreen._brown;
  static const _segmentBg = OwnerProfileScreen._segmentBg;

  @override
  void initState() {
    super.initState();
    // Reload every time the screen opens (the signed-in user may have changed).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ProfileCubit>().load();
      context.read<MyAnimalsCubit>().load();
    });
  }

  BadgeKind _badgeFor(String status) {
    switch (status) {
      case 'pending':
        return BadgeKind.pending;
      case 'adopted':
        return BadgeKind.adopted;
      default:
        return BadgeKind.available;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        foregroundColor: _brown,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          l10n.profile_title,
          style: theme.textTheme.titleLarge?.copyWith(color: _brown),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: RoundIconButton(
              icon: Icons.settings_outlined,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, profile) {
                final user = profile.user;
                if (user.id.isEmpty &&
                    profile.status == ProfileStatus.loading) {
                  return const LoadingStateView();
                }
                if (user.id.isEmpty && profile.status == ProfileStatus.error) {
                  return ErrorStateView(
                    message: l10n.profile_load_error,
                    onRetry: () => context.read<ProfileCubit>().load(),
                  );
                }
                return Center(
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 40,
                          backgroundColor: const Color(0xFFE9D4BD),
                          backgroundImage:
                              ImageStorageService.provider(user.avatar),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        user.name,
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 3),
                        decoration: BoxDecoration(
                          color: _segmentBg,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          l10n.profile_role_owner,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: _brown,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      if (user.wilaya.isNotEmpty)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.location_on_outlined,
                                size: 14, color: AppColors.brown),
                            const SizedBox(width: 3),
                            Text(user.wilaya,
                                style: theme.textTheme.bodySmall),
                          ],
                        ),
                      const SizedBox(height: 14),
                      CustomButton(
                        label: l10n.profile_edit_button,
                        kind: ButtonKind.secondary,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const EditProfileScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 18),

            // My animals: card + rows, all from the database.
            BlocBuilder<MyAnimalsCubit, MyAnimalsState>(
              builder: (context, state) {
                final count = ListingStats(state.items).active;
                const limit = MyAnimalsRepository.ownerLimit;
                final remaining = (limit - count).clamp(0, limit);
                final firstLoad = state.status == MyAnimalsStatus.loading &&
                    state.items.isEmpty;

                final limitSubtitle = remaining == 0
                    ? l10n.profile_limit_reached(limit)
                    : remaining == 1
                        ? l10n.profile_remaining_one
                        : l10n.profile_remaining_many(remaining);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: AppColors.primary
                                      .withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.pets,
                                    size: 20, color: AppColors.primary),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(l10n.profile_my_animals_title,
                                        style: theme.textTheme.titleMedium),
                                    Text(l10n.profile_animals_posted,
                                        style: theme.textTheme.bodySmall),
                                  ],
                                ),
                              ),
                              Text(
                                '$count / $limit',
                                style: theme.textTheme.titleMedium
                                    ?.copyWith(color: AppColors.primary),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          LinearProgressIndicator(
                            value: (count / limit).clamp(0.0, 1.0),
                            minHeight: 6,
                            color: AppColors.primary,
                            backgroundColor: _segmentBg,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            limitSubtitle,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (firstLoad)
                      const Padding(
                        padding: EdgeInsets.all(24),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (state.status == MyAnimalsStatus.error)
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              state.message.isEmpty
                                  ? l10n.profile_my_animals_error
                                  : translateMessage(context, state.message),
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                          TextButton(
                            onPressed: () =>
                                context.read<MyAnimalsCubit>().load(),
                            child: Text(l10n.profile_retry),
                          ),
                        ],
                      )
                    else if (state.items.isEmpty)
                      Text(
                        l10n.profile_my_animals_empty,
                        style: theme.textTheme.bodySmall,
                      )
                    else
                      for (final item in state.items) ...[
                        _animalRow(context, l10n, item),
                        const SizedBox(height: 10),
                      ],
                  ],
                );
              },
            ),

            const SizedBox(height: 12),

            CustomButton(
              label: l10n.profile_post_animal,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PostAnimalScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 12),

            CustomButton(
              label: l10n.profile_edit_my_button,
              kind: ButtonKind.secondary,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const EditProfileScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: 4,
        showPost: true,
        onTap: (index) => navigateToTab(context, index, currentIndex: 4),
        onPost: () => navigateToPost(context),
      ),
    );
  }

  void _confirmDelete(
      BuildContext context, AppLocalizations l10n, MyAnimalItem item) {
    final myAnimals = context.read<MyAnimalsCubit>();
    final animals = context.read<AnimalsCubit>();
    final saved = context.read<SavedCubit>();

    MyConfirmationDialog.show(
      context,
      dialogType: 'delete',
      title: l10n.profile_delete_title(item.name),
      message: l10n.profile_delete_message,
      confirmLabel: l10n.profile_delete_confirm,
      onConfirm: () async {
        final result = await myAnimals.remove(item.id);
        if (result.state) {
          animals.load(); // disappears from Home and Search
          saved.load(); // and from Saved
        }
        return result;
      },
    );
  }

  Widget _animalRow(
      BuildContext context, AppLocalizations l10n, MyAnimalItem item) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 60,
              height: 60,
              child: MyAnimalPhoto(id: item.id),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: theme.textTheme.titleMedium),
                Text(
                  '${item.species} • ${item.ageLabel}',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 6),
                StatusBadge(_badgeFor(item.status)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, size: 20),
            onPressed: () => showListingOptions(context, item.id),
          ),
          GestureDetector(
            onTap: () => _confirmDelete(context, l10n, item),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete_outline,
                  size: 18, color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}