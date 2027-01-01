import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/widgets/state_views.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/router/chat_launcher.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/features/requests/data/models/request_item.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_cubit.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/widgets/request_card.dart';
import 'package:petnet_mobdev_project/core/widgets/status_badge.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';

/// Page 25 - Incoming requests (tabs Received / Sent)
/// Adopters only send requests, so they see the Sent list without tabs.
class IncomingRequestsScreen extends StatefulWidget {
  const IncomingRequestsScreen({super.key});

  @override
  State<IncomingRequestsScreen> createState() => _IncomingRequestsScreenState();
}

class _IncomingRequestsScreenState extends State<IncomingRequestsScreen> {
  bool get _isAdopter =>
      context.watch<AuthCubit>().state.role.toLowerCase() == 'adopter';

  late int _tab;

  @override
  void initState() {
    super.initState();
    final isAdopter =
        context.read<AuthCubit>().state.role.toLowerCase() == 'adopter';
    _tab = isAdopter ? 1 : 0; // 0 = Received, 1 = Sent
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<RequestsCubit>().load();
    });
  }

  List<RequestItem> get _inbox =>
      context.watch<RequestsCubit>().state.received;

  List<RequestItem> get _outbox =>
      context.watch<RequestsCubit>().state.sent;

  static const _segmentBg = Color(0xFFEBDCC8);

  Future<void> _answer(RequestItem r, String status) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await context.read<RequestsCubit>().answer(r.id, status);
    MySnackBar.showOn(messenger, result.message, isError: !result.state);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: 3,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(context, i, currentIndex: 3),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(l10n.requests_title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 14),
            if (!_isAdopter) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: _segmentBg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                          child: _segment(
                              theme, l10n.requests_tab_received, 0)),
                      Expanded(
                          child: _segment(theme, l10n.requests_tab_sent, 1)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
            ],
            Expanded(child: _list(theme, l10n)),
          ],
        ),
      ),
    );
  }

  /// Loading, error, empty or the list of the selected tab.
  Widget _list(ThemeData theme, AppLocalizations l10n) {
    final state = context.watch<RequestsCubit>().state;
    final showSent = _isAdopter || _tab == 1;
    final items = showSent ? state.sent : state.received;

    if (items.isEmpty) {
      if (state.status == RequestsStatus.loading) {
        return const LoadingStateView();
      }
      if (state.status == RequestsStatus.error) {
        return ErrorStateView(
          message: l10n.tr_load_fail,
          onRetry: () => context.read<RequestsCubit>().load(),
        );
      }
      return EmptyStateView(
        icon: Icons.pets,
        title: l10n.tr_no_requests,
      );
    }

    return RefreshIndicator(
      onRefresh: () => context.read<RequestsCubit>().load(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        children: showSent ? _sent(theme, l10n) : _received(theme, l10n),
      ),
    );
  }

  List<Widget> _received(ThemeData theme, AppLocalizations l10n) {
    return [
      for (final r in _inbox) ...[
        RequestCard(
          request: r,
          onAccept: () => _answer(r, 'accepted'),
          onDecline: () => _answer(r, 'declined'),
        ),
        const SizedBox(height: 12),
      ],
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.pets, size: 14, color: AppColors.brown),
            const SizedBox(width: 6),
            Text(l10n.requests_caught_up, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    ];
  }

  void _messageOwner(RequestItem r) {
    Animal? animal;
    for (final a in context.read<AnimalsCubit>().state.animals) {
      if (a.id == r.animalId) animal = a;
    }
    openChatWith(
      context,
      peerUid: r.ownerId!,
      peerName: r.requesterName, // in Sent rows this is the owner
      animal: animal,
    );
  }

  List<Widget> _sent(ThemeData theme, AppLocalizations l10n) {
    return [
      for (final r in _outbox) ...[
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(children: [
            Row(children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.requests_item_title(r.type, r.animalName),
                        style: theme.textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text('${r.requesterName} \u00b7 ${r.date}',
                        style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              StatusBadge(
                r.status == 'pending'
                    ? BadgeKind.pending
                    : r.status == 'declined'
                        ? BadgeKind.urgent
                        : BadgeKind.available,
                label: r.status == 'accepted'
                    ? AppLocalizations.of(context)!.tr_accepted
                    : r.status == 'declined'
                        ? AppLocalizations.of(context)!.tr_declined
                        : null,
              ),
            ]),
            if (r.status == 'accepted' && r.ownerId != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  icon: const Icon(Icons.chat_bubble_outline, size: 18),
                  label: Text(l10n.details_message_owner),
                  onPressed: () => _messageOwner(r),
                ),
              ),
          ]),
        ),
        const SizedBox(height: 12),
      ],
    ];
  }

  Widget _segment(ThemeData theme, String label, int index) {
    final selected = _tab == index;
    return GestureDetector(
      onTap: () => setState(() => _tab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                color: selected ? AppColors.primary : AppColors.brown,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (index == 0 && _inbox.isNotEmpty) ...[
              const SizedBox(width: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text('${_inbox.length}',
                    style: theme.textTheme.labelSmall
                        ?.copyWith(color: Colors.white)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}