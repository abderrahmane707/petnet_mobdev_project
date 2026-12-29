import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_state.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_state.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_card.dart';
import 'package:petnet_mobdev_project/core/widgets/app_chip.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/petnet_logo.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'animal_details_screen.dart';
import 'animals_in_need_screen.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_state.dart';
import 'package:petnet_mobdev_project/features/messages/logic/notifications_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/logic/notifications_state.dart';
import 'package:petnet_mobdev_project/features/messages/presentation/screens/messages_screen.dart';
import 'package:petnet_mobdev_project/features/messages/presentation/screens/notifications_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _chips = ['All', 'Dogs', 'Cats', 'Birds', 'Other'];
  static const _hp = EdgeInsetsDirectional.symmetric(horizontal: 20);

  String _chip = 'All';

  String _chipLabel(AppLocalizations l10n, String chip) => switch (chip) {
        'All' => l10n.home_chip_all,
        'Dogs' => l10n.home_chip_dogs,
        'Cats' => l10n.home_chip_cats,
        'Birds' => l10n.home_chip_birds,
        'Other' => l10n.home_chip_other,
        _ => chip,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: 0,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(context, i, currentIndex: 0),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: BlocBuilder<AnimalsCubit, AnimalsState>(
          builder: (context, state) {
            if (state.status == AnimalsStatus.loading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }
            if (state.status == AnimalsStatus.error) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.home_error_load,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => context.read<AnimalsCubit>().load(),
                        child: Text(l10n.home_retry_button),
                      ),
                    ],
                  ),
                ),
              );
            }

            final urgent =
                state.urgent.where((a) => a.matchesChip(_chip)).toList();
            final nearby =
                state.nearby.where((a) => a.matchesChip(_chip)).toList();

            return ListView(
              padding: const EdgeInsetsDirectional.only(top: 12, bottom: 12),
              children: [
                // Header
                Padding(
                  padding: _hp,
                  child: Row(
                    children: [
                      const PetNetLogo(size: 20),
                      const Spacer(),
                      BlocSelector<MessagesCubit, MessagesState, int>(
                        selector: (s) => s.unreadTotal,
                        builder: (context, unreadTotal) {
                          final badgeText =
                              unreadTotal > 99 ? '99+' : '$unreadTotal';
                          return Stack(
                            clipBehavior: Clip.none,
                            children: [
                              RoundIconButton(
                                icon: Icons.chat_bubble_outline,
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const MessagesScreen(),
                                  ),
                                ),
                              ),
                              if (unreadTotal > 0)
                                PositionedDirectional(
                                  top: -4,
                                  end: -4,
                                  child: IgnorePointer(
                                    child: Container(
                                      constraints:
                                          const BoxConstraints(minWidth: 18),
                                      height: 18,
                                      padding:
                                          const EdgeInsetsDirectional.symmetric(
                                        horizontal: 4,
                                      ),
                                      alignment: AlignmentDirectional.center,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(
                                          AppRadius.pill,
                                        ),
                                      ),
                                      child: Text(
                                        badgeText,
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
                                          color: AppColors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      BlocSelector<NotificationsCubit, NotificationsState, int>(
                        selector: (s) => s.unreadCount,
                        builder: (context, unreadCount) {
                          final badgeText =
                              unreadCount > 99 ? '99+' : '$unreadCount';
                          return Stack(
                            clipBehavior: Clip.none,
                            children: [
                              RoundIconButton(
                                icon: Icons.notifications_none,
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const NotificationsScreen(),
                                  ),
                                ),
                              ),
                              if (unreadCount > 0)
                                PositionedDirectional(
                                  top: -4,
                                  end: -4,
                                  child: IgnorePointer(
                                    child: Container(
                                      constraints:
                                          const BoxConstraints(minWidth: 18),
                                      height: 18,
                                      padding:
                                          const EdgeInsetsDirectional.symmetric(
                                        horizontal: 4,
                                      ),
                                      alignment: AlignmentDirectional.center,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(
                                          AppRadius.pill,
                                        ),
                                      ),
                                      child: Text(
                                        badgeText,
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
                                          color: AppColors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Greeting + location
                Padding(
                  padding: _hp,
                  child: BlocBuilder<AuthCubit, AuthState>(
                    builder: (_, authState) {
                      final firstName = authState.firstName;
                      final greeting = firstName == null
                          ? l10n.home_welcome_default
                          : l10n.home_welcome_name(firstName);
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            greeting,
                            style: theme.textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsetsDirectional.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.pill),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 14,
                                  color: AppColors.brown,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  authState.displayWilaya,
                                  style: theme.textTheme.labelMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 18),

                // Search bar
                Padding(
                  padding: _hp,
                  child: GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SearchScreen()),
                    ),
                    child: Container(
                      height: 52,
                      padding:
                          const EdgeInsetsDirectional.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search,
                            size: 20,
                            color: AppColors.brown,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              l10n.home_search_hint,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppColors.textHint,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.filter_alt_outlined,
                            size: 20,
                            color: AppColors.brown,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Species chips
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: _hp,
                    itemCount: _chips.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (_, i) => AppChip(
                      label: _chipLabel(l10n, _chips[i]),
                      selected: _chip == _chips[i],
                      onTap: () => setState(() => _chip = _chips[i]),
                    ),
                  ),
                ),
                const SizedBox(height: 22),

                // Animals in need of help
                Padding(
                  padding: _hp,
                  child: _SectionHeader(
                    title: l10n.home_urgent_title,
                    seeAllLabel: l10n.home_see_all,
                    leadingIcon: Icons.favorite,
                    onSeeAll: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AnimalsInNeedScreen(),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                if (urgent.isEmpty)
                  Padding(
                    padding: _hp,
                    child: _EmptyNote(l10n.home_urgent_empty),
                  )
                else
                  SizedBox(
                    height: 256,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: _hp,
                      itemCount: urgent.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 12),
                      itemBuilder: (_, i) => AnimalCard(
                        animal: urgent[i],
                        variant: AnimalCardVariant.urgent,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                AnimalDetailsScreen(animal: urgent[i]),
                          ),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 18),
                const Padding(padding: _hp, child: Divider()),
                const SizedBox(height: 18),

                // Near you
                Padding(
                  padding: _hp,
                  child: _SectionHeader(
                    title: l10n.home_nearby_title,
                    seeAllLabel: l10n.home_see_all,
                    onSeeAll: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SearchScreen()),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                if (nearby.isEmpty)
                  Padding(
                    padding: _hp,
                    child: _EmptyNote(l10n.home_nearby_empty),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: _hp,
                    itemCount: nearby.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      mainAxisExtent: 236,
                    ),
                    itemBuilder: (_, i) => AnimalCard(
                      animal: nearby[i],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AnimalDetailsScreen(animal: nearby[i]),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String seeAllLabel;
  final IconData? leadingIcon;
  final VoidCallback onSeeAll;

  const _SectionHeader({
    required this.title,
    required this.seeAllLabel,
    required this.onSeeAll,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        if (leadingIcon != null) ...[
          Icon(leadingIcon, size: 18, color: AppColors.urgent),
          const SizedBox(width: 8),
        ],
        Expanded(child: Text(title, style: theme.textTheme.titleLarge)),
        TextButton(
          onPressed: onSeeAll,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(seeAllLabel),
        ),
      ],
    );
  }
}

class _EmptyNote extends StatelessWidget {
  final String text;
  const _EmptyNote(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: Theme.of(context).textTheme.bodySmall);
  }
}
