import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_state.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'chat_screen.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/screens/incoming_requests_screen.dart';

/// Page 15 - Notifications
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final Set<String> _readIds = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<MessagesCubit>().loadNotifications();
    });
  }

  void _markAllRead(List<AppNotification> items) {
    setState(() {
      for (final n in items) {
        _readIds.add(n.id);
      }
    });
  }

  Future<void> _openNotification(AppNotification n) async {
    setState(() => _readIds.add(n.id));
    final navigator = Navigator.of(context);
    final messagesCubit = context.read<MessagesCubit>();
    final animalsCubit = context.read<AnimalsCubit>();

    switch (n.kind) {
      case NotificationKind.request:
        navigator.push(
          MaterialPageRoute(builder: (_) => const IncomingRequestsScreen()),
        );
      case NotificationKind.message:
        final thread =
            await messagesCubit.resolveThreadForRecipient('Refuge El Rifq');
        if (!mounted) return;
        navigator.push(
          MaterialPageRoute(
            builder: (_) => ChatScreen(thread: thread),
          ),
        );
      case NotificationKind.listing:
      case NotificationKind.adopted:
        final animal =
            await animalsCubit.getAnimalById(n.animalId ?? 'rami') ??
                (animalsCubit.state.animals.isNotEmpty
                    ? animalsCubit.state.animals.first
                    : null);
        if (!mounted || animal == null) return;
        navigator.push(
          MaterialPageRoute(
            builder: (_) => AnimalDetailsScreen(animal: animal),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(context, i, currentIndex: -1),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: BlocBuilder<MessagesCubit, MessagesState>(
          builder: (context, state) {
            final items = state.notifications;
            final todayItems = items.where((n) => n.isToday).toList();
            final earlierItems = items.where((n) => !n.isToday).toList();

            return Column(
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
                        onPressed: () => _markAllRead(items),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(44, 36),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text('Mark all read'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // List
                Expanded(
                  child: state.status == MessagesStatus.loading && items.isEmpty
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        )
                      : state.status == MessagesStatus.error && items.isEmpty
                          ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      state.message.isEmpty
                                          ? 'Could not load notifications.'
                                          : state.message,
                                      textAlign: TextAlign.center,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                    const SizedBox(height: 12),
                                    ElevatedButton(
                                      onPressed: () => context
                                          .read<MessagesCubit>()
                                          .loadNotifications(),
                                      child: const Text('Try again'),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : ListView(
                              padding:
                                  const EdgeInsets.fromLTRB(20, 0, 20, 24),
                              children: [
                                if (todayItems.isNotEmpty) ...[
                                  Text('Today',
                                      style: theme.textTheme.titleSmall),
                                  const SizedBox(height: 10),
                                  for (final item in todayItems) ...[
                                    _NotificationRow(
                                      item: item,
                                      isUnread: item.unread &&
                                          !_readIds.contains(item.id),
                                      onTap: () => _openNotification(item),
                                    ),
                                    const SizedBox(height: 10),
                                  ],
                                ],
                                if (earlierItems.isNotEmpty) ...[
                                  const SizedBox(height: 6),
                                  Text('Earlier',
                                      style: theme.textTheme.titleSmall),
                                  const SizedBox(height: 10),
                                  for (final item in earlierItems) ...[
                                    _NotificationRow(
                                      item: item,
                                      isUnread: item.unread &&
                                          !_readIds.contains(item.id),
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
            );
          },
        ),
      ),
    );
  }
}

class _NotificationRow extends StatelessWidget {
  final AppNotification item;
  final bool isUnread;
  final VoidCallback onTap;

  const _NotificationRow({
    required this.item,
    required this.isUnread,
    required this.onTap,
  });

  (IconData, Color, Color) get _iconStyle => switch (item.kind) {
        NotificationKind.request => (
            Icons.favorite_border,
            AppColors.primary,
            AppColors.primarySoft,
          ),
        NotificationKind.message => (
            Icons.chat_bubble_outline,
            AppColors.brown,
            AppColors.background,
          ),
        NotificationKind.listing => (
            Icons.check,
            AppColors.green,
            AppColors.greenSoft,
          ),
        NotificationKind.adopted => (
            Icons.pets,
            AppColors.adopted,
            AppColors.adoptedSoft,
          ),
      };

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
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: bg,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 18, color: fg),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 2),
                  Text(item.subtitle, style: theme.textTheme.bodySmall),
                  const SizedBox(height: 4),
                  Text(item.time, style: theme.textTheme.labelSmall),
                ],
              ),
            ),
            if (isUnread)
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(top: 6, left: 8),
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
