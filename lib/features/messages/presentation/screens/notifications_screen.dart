
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/logic/notifications_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/logic/notifications_state.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/screens/incoming_requests_screen.dart';
import 'chat_screen.dart';
import 'messages_screen.dart';

/// Page 15 - Notifications
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  Future<void> _markAllRead() async {
    final result = await context.read<NotificationsCubit>().markAllRead();
    if (!mounted) return;
    if (result.state) {
      if (result.message.isNotEmpty) {
        MySnackBar.success(context, result.message);
      }
    } else {
      MySnackBar.error(context, result.message);
    }
  }

  Future<void> _openNotification(AppNotification n) async {
    await context.read<NotificationsCubit>().markRead(n.id);
    if (!mounted) return;

    switch (n.kind) {
      case NotificationKind.request:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const IncomingRequestsScreen()),
        );
      case NotificationKind.message:
        final threads = context.read<MessagesCubit>().state.threads;
        final match = threads.where((t) => t.name == 'Refuge El Rifq').toList();
        if (match.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ChatScreen(thread: match.first)),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MessagesScreen()),
          );
        }
      case NotificationKind.listing:
      case NotificationKind.adopted:
        final animal =
            await context.read<AnimalsCubit>().getAnimalById(n.animalId ?? 'rami');
        if (!mounted || animal == null) return;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AnimalDetailsScreen(animal: animal),
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.chevron_left,
                    onTap: () => Navigator.maybePop(context),
                  ),

                  Expanded(
                    child: Text(
                      'Notifications',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),

                  TextButton(
                    onPressed: () => _markAllRead(context),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(44, 36),
                      tapTargetSize:
                          MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text('Mark all read'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Notifications list
            Expanded(
              child: state.status == NotificationsStatus.loading &&
                      state.items.isEmpty
                  ? const Center(
                      child:
                          CircularProgressIndicator(color: AppColors.primary),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      children: [
                        if (todayItems.isNotEmpty) ...[
                          Text('Today', style: theme.textTheme.titleSmall),
                          const SizedBox(height: 10),
                          for (final item in todayItems) ...[
                            _NotificationRow(
                              item: item,
                              isUnread: item.unread,
                              onTap: () => _openNotification(item),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ],
                        if (earlierItems.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text('Earlier', style: theme.textTheme.titleSmall),
                          const SizedBox(height: 10),
                          for (final item in earlierItems) ...[
                            _NotificationRow(
                              item: item,
                              isUnread: item.unread,
                              onTap: () => _openNotification(item),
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
                                "That's all for now",
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'This little one is keeping watch.',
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
    switch (item.kind.name) {
      case 'request':
        return (
          Icons.favorite_border,
          AppColors.primary,
          AppColors.primarySoft,
        );

      case 'message':
        return (
          Icons.chat_bubble_outline,
          AppColors.brown,
          AppColors.background,
        );

      case 'listing':
        return (
          Icons.check,
          AppColors.green,
          AppColors.greenSoft,
        );

      case 'adopted':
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
                margin: const EdgeInsets.only(
                  top: 6,
                  left: 8,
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