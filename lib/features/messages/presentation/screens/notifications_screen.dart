import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/features/plans/presentation/screens/manage_subscription_screen.dart';
import 'package:petnet_mobdev_project/core/router/chat_launcher.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/core/widgets/state_views.dart';
import 'package:petnet_mobdev_project/features/animals/data/dummy_animals.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/features/messages/data/conversations_repository.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';
import 'package:petnet_mobdev_project/features/messages/logic/notifications_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/logic/notifications_state.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/screens/incoming_requests_screen.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Page 15 - Notifications
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  void _markAllRead(BuildContext context) {
    context.read<NotificationsCubit>().markAllRead();
  }

  Future<void> _openNotification(
    BuildContext context,
    dynamic notification,
  ) async {
    // Mark notification as read through the Cubit.
    context.read<NotificationsCubit>().markRead(notification.id);

    switch (notification.kind) {
      case NotificationKind.plan:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ManageSubscriptionScreen(),
          ),
        );
        break;

      case NotificationKind.request:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const IncomingRequestsScreen(),
          ),
        );
        break;

      case NotificationKind.message:
        final l10n = AppLocalizations.of(context)!;
        final rawConversationId =
            (notification.conversationId as String?)?.trim() ?? '';
        final conversationId = rawConversationId.isNotEmpty
            ? rawConversationId
            : ((notification.animalId as String?)?.trim() ?? '');
        final myUid = FirebaseAuth.instance.currentUser?.uid ?? '';
        final peerUid = ConversationsRepository.peerUidOf(
          conversationId,
          myUid,
        );
        if (peerUid != null && peerUid.isNotEmpty) {
          final peerName = (notification.title as String?)?.trim() ?? '';
          openChatWith(
            context,
            peerUid: peerUid,
            peerName:
                peerName.isEmpty ? l10n.notifications_chat_fallback : peerName,
          );
        } else {
          MySnackBar.error(context, l10n.notifications_chat_unavailable);
        }
        break;

      case NotificationKind.listing:
      case NotificationKind.adopted:
        final rawId = (notification.animalId as String?)?.trim() ?? '';
        final targetId = rawId.isNotEmpty ? rawId : 'rami';
        final cubit = context.read<AnimalsCubit>();

        Animal? animal;
        for (final a in cubit.state.animals) {
          if (a.id == targetId) {
            animal = a;
            break;
          }
        }
        animal ??= await cubit.getAnimalById(targetId);
        animal ??= findAnimal(targetId);

        if (!context.mounted) return;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AnimalDetailsScreen(animal: animal!),
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final state = context.watch<NotificationsCubit>().state;

    final todayItems = state.items.where((n) => n.isToday).toList();
    final earlierItems = state.items.where((n) => !n.isToday).toList();

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(
          context,
          i,
          currentIndex: -1,
        ),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 0),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.chevron_left,
                    onTap: () => Navigator.maybePop(context),
                  ),
                  Expanded(
                    child: Text(
                      l10n.notifications_title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  TextButton(
                    onPressed: () => _markAllRead(context),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(44, 36),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(l10n.notifications_mark_all_read),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Notifications list
            Expanded(
              child: state.status == NotificationsStatus.loading &&
                      state.items.isEmpty
                  ? const LoadingStateView()
                  : state.status == NotificationsStatus.error &&
                          state.items.isEmpty
                      ? ErrorStateView(
                          message: state.message.isEmpty
                              ? l10n.notifications_load_error
                              : state.message,
                          retryLabel: l10n.home_retry_button,
                          onRetry: () =>
                              context.read<NotificationsCubit>().load(),
                        )
                      : ListView(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            20,
                            0,
                            20,
                            24,
                          ),
                          children: [
                            // Error banner when cached items are still visible
                            if (state.status == NotificationsStatus.error)
                              Padding(
                                padding:
                                    const EdgeInsetsDirectional.only(bottom: 12),
                                child: Text(
                                  state.message.isEmpty
                                      ? l10n.notifications_load_error
                                      : state.message,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(color: Colors.red),
                                ),
                              )

                            // Empty state
                            else if (state.items.isEmpty)
                              EmptyStateView(
                                icon: Icons.notifications_none,
                                title: l10n.notifications_empty,
                              ),

                            // Today
                            if (todayItems.isNotEmpty) ...[
                              Text(
                                l10n.notifications_today,
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 10),
                              for (final item in todayItems) ...[
                                _NotificationRow(
                                  item: item,
                                  isUnread: item.unread,
                                  onTap: () => _openNotification(context, item),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ],

                            // Earlier
                            if (earlierItems.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Text(
                                l10n.notifications_earlier,
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 10),
                              for (final item in earlierItems) ...[
                                _NotificationRow(
                                  item: item,
                                  isUnread: item.unread,
                                  onTap: () => _openNotification(context, item),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ],

                            const SizedBox(height: 18),

                            // Empty-state sleeping cat footer
                            Center(
                              child: Column(
                                children: [
                                  Image.asset(
                                    'assets/images/cat_sleeping.png',
                                    height: 80,
                                    errorBuilder: (_, _, _) => const Icon(
                                      Icons.pets,
                                      size: 48,
                                      color: AppColors.textHint,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    l10n.notifications_footer_title,
                                    style: theme.textTheme.titleSmall,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n.notifications_footer_subtitle,
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationRow extends StatelessWidget {
  final dynamic item;
  final bool isUnread;
  final VoidCallback onTap;

  const _NotificationRow({
    required this.item,
    required this.isUnread,
    required this.onTap,
  });

  (IconData, Color, Color) get _iconStyle {
    switch (item.kind) {
      case NotificationKind.request:
        return (
          Icons.favorite_border,
          AppColors.primary,
          AppColors.primarySoft,
        );

      case NotificationKind.message:
        return (
          Icons.chat_bubble_outline,
          AppColors.brown,
          AppColors.background,
        );

      case NotificationKind.listing:
        return (
          Icons.check,
          AppColors.green,
          AppColors.greenSoft,
        );

      case NotificationKind.adopted:
        return (
          Icons.pets,
          AppColors.adopted,
          AppColors.adoptedSoft,
        );

      default:
        return (
          Icons.notifications_outlined,
          AppColors.primary,
          AppColors.primarySoft,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (icon, fg, bg) = _iconStyle;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: AppColors.border,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Notification icon
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: bg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 18,
                color: fg,
              ),
            ),

            const SizedBox(width: 12),

            // Notification information
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.time,
                    style: theme.textTheme.labelSmall,
                  ),
                ],
              ),
            ),

            // Unread indicator
            if (isUnread)
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsetsDirectional.only(
                  top: 6,
                  start: 8,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
