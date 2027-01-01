import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/widgets/state_views.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_state.dart';
import 'package:petnet_mobdev_project/features/profile/logic/my_animals_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/config/posting_limits.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/listing_stats.dart';
import 'package:petnet_mobdev_project/features/profile/logic/my_animals_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/features/requests/data/models/request_item.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_cubit.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_card.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/widgets/request_card.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/features/messages/logic/notifications_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/logic/notifications_state.dart';
import 'package:petnet_mobdev_project/features/plans/presentation/screens/choose_plan_screen.dart';
import 'package:petnet_mobdev_project/features/plans/presentation/screens/manage_subscription_screen.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';
import 'package:petnet_mobdev_project/core/config/plan_config.dart';
import 'package:petnet_mobdev_project/core/services/sync/subscription_sync.dart';
import 'incoming_requests_screen.dart';
import 'package:petnet_mobdev_project/features/messages/presentation/screens/notifications_screen.dart';

/// Page 23 (plus = false) and page 24 (plus = true) - Shelter dashboard
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  static const _brown = Color(0xFF4B2A1B);
  static const _orange = Color(0xFFE07B39);

  static bool _isPending(RequestItem r) => r.status.toLowerCase() == 'pending';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<RequestsCubit>().load();
      context.read<ProfileCubit>().load();
      context.read<MyAnimalsCubit>().load();
    });
  }

  Future<void> _answer(RequestItem r, String status) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await context.read<RequestsCubit>().answer(r.id, status);
    MySnackBar.showOn(messenger, result.message, isError: !result.state);
  }

  void _openRequests() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const IncomingRequestsScreen()),
    );
  }

  void _openPlans() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChoosePlanScreen()),
    );
  }

  // Checks the free limit itself and opens the limit sheet (page 26).
  void _post() => navigateToPost(context);

  void _openManage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ManageSubscriptionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final plus = context.watch<SettingsCubit>().state.hasPlus;
    final user = context.watch<ProfileCubit>().state.user;
    final shelterName =
        user.orgName.trim().isNotEmpty ? user.orgName : user.name;
    final mine = context.watch<MyAnimalsCubit>().state;
    final stats = ListingStats(mine.items);
    final listingsLoading =
        mine.status == MyAnimalsStatus.loading && mine.items.isEmpty;
    final listingsFailed =
        mine.status == MyAnimalsStatus.error && mine.items.isEmpty;
    final noCount = listingsLoading || listingsFailed;
    final animals = stats.activeItems.map((a) => a.animal!).toList();
    final canAdd =
        canPost(role: 'shelter', hasPlus: plus, activeCount: stats.active);
    final requestsState = context.watch<RequestsCubit>().state;
    final requests = requestsState.received;
    final pending = requests.where(_isPending).toList();

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: true,
        onTap: (i) => i == 3
            ? _openRequests()
            : navigateToTab(context, i, role: 'shelter'),
        onPost: _post,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          children: [
            // Header
            Row(
              children: [
                RoundIconButton(
                  icon: Icons.chevron_left,
                  onTap: () => Navigator.maybePop(context),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.dashboard_welcome_back,
                          style: theme.textTheme.bodySmall),
                      Text(shelterName,
                          style: theme.textTheme.headlineSmall),
                    ],
                  ),
                ),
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
                              builder: (_) => const NotificationsScreen(),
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
                                padding: const EdgeInsetsDirectional.symmetric(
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
                                  style: theme.textTheme.labelSmall?.copyWith(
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
            const SizedBox(height: 16),

            // Plan card
            plus
                ? _plusCard(theme, l10n)
                : _freeCard(theme, l10n, stats.active),
            const SizedBox(height: 12),

            // Counters
            Row(
              children: [
                Expanded(
                  child: _stat(
                      theme, Icons.pets, noCount ? '-' : '${stats.active}', l10n.dashboard_active_listings),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _stat(theme, Icons.favorite_border,
                      noCount ? '-' : '${stats.placedThisMonth}',
                      l10n.dashboard_placed_month),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Incoming requests: only the top one
            Row(
              children: [
                Expanded(
                  child: Text(l10n.dashboard_incoming_requests,
                      style: theme.textTheme.titleLarge),
                ),
                TextButton(
                  onPressed: _openRequests,
                  child: Text(l10n.dashboard_see_all),
                ),
              ],
            ),
            if (requests.isEmpty &&
                requestsState.status == RequestsStatus.loading)
              const LoadingStateView()
            else if (requests.isEmpty &&
                requestsState.status == RequestsStatus.error)
              ErrorStateView(
                message: l10n.tr_load_fail,
                onRetry: () => context.read<RequestsCubit>().load(),
              )
            else if (pending.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Center(
                  child: Text(l10n.dashboard_caught_up,
                      style: theme.textTheme.bodySmall),
                ),
              )
            else
              RequestCard(
                request: pending.first,
                onAccept: () => _answer(pending.first, 'accepted'),
                onDecline: () => _answer(pending.first, 'declined'),
              ),
            const SizedBox(height: 18),

            // Active listings
            Row(
              children: [
                Expanded(
                  child: Text(l10n.dashboard_active_listings,
                      style: theme.textTheme.titleLarge),
                ),
                TextButton.icon(
                  onPressed: _post,
                  icon: canAdd
                      ? const SizedBox.shrink()
                      : const Icon(Icons.lock_outline, size: 14),
                  label: Text(l10n.dashboard_post_animal),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (listingsLoading)
              const LoadingStateView()
            else if (listingsFailed)
              ErrorStateView(
                message: l10n.profile_my_animals_error,
                onRetry: () => context.read<MyAnimalsCubit>().load(),
              )
            else if (animals.isEmpty)
              Text(l10n.profile_my_animals_empty,
                  style: theme.textTheme.bodySmall),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: animals.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                mainAxisExtent: 236,
              ),
              itemBuilder: (_, i) => AnimalCard(
                animal: animals[i],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AnimalDetailsScreen(animal: animals[i]),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _freeCard(ThemeData theme, AppLocalizations l10n, int used) {
    const limit = PlanConfig.freeShelterLimit;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _brown,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.dashboard_free_plan_badge,
              style: theme.textTheme.labelSmall?.copyWith(
                color: _orange,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
              )),
          const SizedBox(height: 6),
          Text(l10n.dashboard_free_plan_usage(used, limit),
              style: theme.textTheme.titleLarge?.copyWith(color: Colors.white)),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: (used / limit).clamp(0.0, 1.0),
            minHeight: 5,
            color: _orange,
            backgroundColor: Colors.white24,
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: _openPlans,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: _orange,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.dashboard_subscribe_cta(PlanConfig.freeShelterLimit + 1),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      )),
                  const SizedBox(width: 4),
                  const Icon(Icons.chevron_right, size: 16, color: Colors.white),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _date(BuildContext context, DateTime? date) => date == null
      ? ''
      : MaterialLocalizations.of(context).formatMediumDate(date);

  Widget _plusCard(ThemeData theme, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _brown,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.dashboard_plus_badge,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: _orange,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    )),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check, size: 12, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(l10n.dashboard_active_badge,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        )),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(l10n.dashboard_plus_title,
              style: theme.textTheme.titleLarge?.copyWith(color: Colors.white)),
          const SizedBox(height: 2),
          Text(
              l10n.dashboard_plus_renews(
                  _date(context, SubscriptionSync.instance.info.planUntil)),
              style: theme.textTheme.bodySmall?.copyWith(color: Colors.white70)),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: _openManage,
            child: Text(l10n.dashboard_manage_sub,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: _orange,
                  fontWeight: FontWeight.w700,
                )),
          ),
        ],
      ),
    );
  }

  Widget _stat(ThemeData theme, IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.green),
          const SizedBox(height: 6),
          Text(value, style: theme.textTheme.headlineSmall),
          Text(label, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
