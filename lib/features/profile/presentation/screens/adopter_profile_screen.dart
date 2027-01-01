import 'package:petnet_mobdev_project/core/utils/message_translator.dart';
import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/widgets/state_views.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_state.dart';
import 'package:petnet_mobdev_project/features/requests/data/models/request_item.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/presentation/widgets/my_animal_photo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/services/image_storage_service.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/core/widgets/status_badge.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_state.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_image.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_state.dart';
import 'package:petnet_mobdev_project/features/saved/logic/saved_cubit.dart';
import 'package:petnet_mobdev_project/features/saved/logic/saved_state.dart';
import 'edit_profile_screen.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/screens/incoming_requests_screen.dart';
import 'package:petnet_mobdev_project/features/settings/presentation/screens/settings_screen.dart';

class AdopterProfileScreen extends StatefulWidget {
  const AdopterProfileScreen({super.key});

  @override
  State<AdopterProfileScreen> createState() => _AdopterProfileScreenState();
}

class _AdopterProfileScreenState extends State<AdopterProfileScreen> {
  int selectedTab = 0;

  static const _bg = Color(0xFFF7EBDD);
  static const _brown = Color(0xFF4B2A1B);
  static const _segmentBg = Color(0xFFEBDCC8);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<ProfileCubit>().load();
    });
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
          children: [
            BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, profile) {
                final user = profile.user;

                if (profile.status == ProfileStatus.loading &&
                    user.id.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: Center(
                      child:
                          CircularProgressIndicator(color: AppColors.primary),
                    ),
                  );
                }

                if (profile.status == ProfileStatus.error && user.id.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Column(
                      children: [
                        Text(
                          profile.message.isEmpty
                              ? l10n.profile_load_error
                              : translateMessage(context, profile.message),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () => context.read<ProfileCubit>().load(),
                          child: Text(l10n.profile_retry),
                        ),
                      ],
                    ),
                  );
                }

                final avatarProvider = user.avatar.isNotEmpty
                    ? ImageStorageService.provider(user.avatar)
                    : const AssetImage('assets/images/profile.png');

                return Column(
                  children: [
                    // Avatar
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
                        backgroundImage: avatarProvider,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(user.name, style: theme.textTheme.headlineSmall),

                    const SizedBox(height: 6),

                    // Role pill
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 3),
                      decoration: BoxDecoration(
                        color: _segmentBg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        l10n.profile_role_adopter,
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
                          const Icon(
                            Icons.location_on_outlined,
                            size: 14,
                            color: AppColors.brown,
                          ),
                          const SizedBox(width: 3),
                          Text(user.wilaya, style: theme.textTheme.bodySmall),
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
                );
              },
            ),

            const SizedBox(height: 18),

            // Segmented tabs
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: _segmentBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(child: _segment(theme, l10n.profile_tab_saved, 0)),
                  Expanded(
                      child: _segment(theme, l10n.profile_tab_requests, 1)),
                ],
              ),
            ),

            const SizedBox(height: 18),

            if (selectedTab == 0) ...[
              _buildSavedAnimalsTab(context, theme, l10n),
            ] else ...[
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.profile_recent_requests,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              const SizedBox(height: 10),
              _buildRequestsTab(context, theme),
            ],
          ],
        ),
      ),

      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: 4,
        onTap: (index) => navigateToTab(context, index, currentIndex: 4),
      ),
    );
  }

  Widget _segment(ThemeData theme, String label, int index) {
    final selected = selectedTab == index;
    return GestureDetector(
      onTap: () {
        setState(() => selectedTab = index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: selected ? AppColors.primary : _brown,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildSavedAnimalsTab(
      BuildContext context, ThemeData theme, AppLocalizations l10n) {
    final savedState = context.watch<SavedCubit>().state;
    final animalsState = context.watch<AnimalsCubit>().state;

    if (savedState.status == SavedStatus.loading ||
        (animalsState.status == AnimalsStatus.loading &&
            animalsState.animals.isEmpty)) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    if (savedState.status == SavedStatus.error) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Text(translateMessage(context, savedState.message), style: theme.textTheme.bodyMedium),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.read<SavedCubit>().load(),
              child: Text(l10n.profile_try_again),
            ),
          ],
        ),
      );
    }

    final saved = animalsState.listed
        .where((a) => savedState.isSaved(a.id))
        .toList();

    if (saved.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          children: [
            const Icon(Icons.favorite_border, size: 36, color: AppColors.brown),
            const SizedBox(height: 8),
            Text(l10n.profile_saved_empty_title,
                style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              l10n.profile_saved_empty_subtitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        for (var i = 0; i < saved.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _animalCard(context, saved[i])),
              const SizedBox(width: 12),
              Expanded(
                child: i + 1 < saved.length
                    ? _animalCard(context, saved[i + 1])
                    : const SizedBox(),
              ),
            ],
          ),
        ],
      ],
    );
  }

  BadgeKind _badgeFor(Animal animal) {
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

  Widget _animalCard(BuildContext context, Animal animal) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AnimalDetailsScreen(animal: animal),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: AnimalImage(animal: animal, iconSize: 32),
                  ),
                ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: GestureDetector(
                    onTap: () async {
                      final result =
                          await context.read<SavedCubit>().toggle(animal.id);
                      if (!context.mounted) return;
                      if (result.state) {
                        MySnackBar.success(context, result.message);
                      } else {
                        MySnackBar.error(context, result.message);
                      }
                    },
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                        size: 17,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(animal.name, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    '${animal.species} • ${animal.ageLabel}',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 6),
                  StatusBadge(_badgeFor(animal)),
                  const SizedBox(height: 4),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The requests I sent, newest first. Tapping one opens the Requests page.
  Widget _buildRequestsTab(BuildContext context, ThemeData theme) {
    final state = context.watch<RequestsCubit>().state;
    final sent = state.sent;
    if (sent.isEmpty && state.status == RequestsStatus.loading) {
      return const LoadingStateView();
    }
    if (sent.isEmpty && state.status == RequestsStatus.error) {
      return ErrorStateView(
        message: AppLocalizations.of(context)!.tr_load_fail,
        onRetry: () => context.read<RequestsCubit>().load(),
      );
    }
    if (sent.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Text(AppLocalizations.of(context)!.tr_no_requests, style: theme.textTheme.bodySmall),
      );
    }
    return Column(
      children: [
        for (final request in sent) ...[
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const IncomingRequestsScreen(),
              ),
            ),
            child: _requestCard(context, request),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }

  Widget _requestCard(BuildContext context, RequestItem request) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final accepted = request.status == 'accepted';
    final declined = request.status == 'declined';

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
            child: Container(
              width: 48,
              height: 48,
              color: theme.colorScheme.primary.withValues(alpha: 0.1),
              child: MyAnimalPhoto(id: request.animalId),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.requests_item_title(request.type, request.animalName),
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  '${request.requesterName} \u00b7 ${request.date}',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          StatusBadge(
            accepted
                ? BadgeKind.available
                : declined
                    ? BadgeKind.urgent
                    : BadgeKind.pending,
            label: accepted
                ? AppLocalizations.of(context)!.tr_accepted
                : declined
                    ? AppLocalizations.of(context)!.tr_declined
                    : null,
          ),
        ],
      ),
    );
  }
}