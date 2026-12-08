import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/database/mock_data.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/widgets/request_card.dart';
import 'package:petnet_mobdev_project/core/widgets/status_badge.dart';

/// Page 25 - Incoming requests (tabs Received / Sent)
/// Adopters only send requests, so they see the Sent list without tabs.
class IncomingRequestsScreen extends StatefulWidget {
  const IncomingRequestsScreen({super.key});

  @override
  State<IncomingRequestsScreen> createState() => _IncomingRequestsScreenState();
}

class _IncomingRequestsScreenState extends State<IncomingRequestsScreen> {
  bool get _isAdopter => selectedUserRole.toLowerCase() == 'adopter';

  late int _tab = _isAdopter ? 1 : 0; // 0 = Received, 1 = Sent

  static const _segmentBg = Color(0xFFEBDCC8);

  void _answer(MockRequest r, String text) {
    setState(() => receivedRequests.remove(r));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
            Text('Requests', style: theme.textTheme.titleLarge),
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
                      Expanded(child: _segment(theme, 'Received', 0)),
                      Expanded(child: _segment(theme, 'Sent', 1)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
            ],
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                children: (_isAdopter || _tab == 1)
                    ? _sent(theme)
                    : _received(theme),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _received(ThemeData theme) {
    return [
      for (final r in receivedRequests) ...[
        RequestCard(
          request: r,
          onAccept: () => _answer(r, 'Accepted'),
          onDecline: () => _answer(r, 'Declined'),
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
            Text("You're all caught up", style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    ];
  }

  List<Widget> _sent(ThemeData theme) {
    return [
      for (final r in kSentRequests) ...[
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${r.type} request - ${r.animalName}',
                        style: theme.textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text('${r.requesterName} \u00b7 ${r.date}',
                        style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              StatusBadge(r.status == 'Pending'
                  ? BadgeKind.pending
                  : BadgeKind.available),
            ],
          ),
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
            if (index == 0 && receivedRequests.isNotEmpty) ...[
              const SizedBox(width: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text('${receivedRequests.length}',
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