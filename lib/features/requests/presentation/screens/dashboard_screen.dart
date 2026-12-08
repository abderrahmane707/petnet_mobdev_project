import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/features/animals/data/dummy_animals.dart';
import 'package:petnet_mobdev_project/core/database/mock_data.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_card.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/widgets/request_card.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/features/plans/presentation/screens/choose_plan_screen.dart';
import 'package:petnet_mobdev_project/features/plans/presentation/screens/free_plan_limit_sheet.dart';
import 'incoming_requests_screen.dart';
import 'package:petnet_mobdev_project/features/messages/presentation/screens/notifications_screen.dart';

/// Page 23 (plus = false) and page 24 (plus = true) - Shelter dashboard
class DashboardScreen extends StatefulWidget {
  final bool plus;
  const DashboardScreen({super.key, this.plus = false});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  static const _brown = Color(0xFF4B2A1B);
  static const _orange = Color(0xFFE07B39);

  void _answer(MockRequest r, String text) {
    setState(() => receivedRequests.remove(r));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // Wait for the Requests page to close, then refresh: requests answered
  // there must disappear here too.
  Future<void> _openRequests() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const IncomingRequestsScreen()),
    );
    if (mounted) setState(() {});
  }

  void _openPlans() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChoosePlanScreen()),
    );
  }

  void _post() {
    if (widget.plus) {
      navigateToPost(context);
    } else {
      showFreePlanLimitSheet(context); // page 26
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final animals = kAnimals.take(4).toList();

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
                      Text('Welcome back,', style: theme.textTheme.bodySmall),
                      Text('Refuge El Rifq',
                          style: theme.textTheme.headlineSmall),
                    ],
                  ),
                ),
                RoundIconButton(
                  icon: Icons.notifications_none,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NotificationsScreen(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Plan card
            widget.plus ? _plusCard(theme) : _freeCard(theme),
            const SizedBox(height: 12),

            // Counters
            Row(
              children: [
                Expanded(child: _stat(theme, Icons.pets, '12', 'Active listings')),
                const SizedBox(width: 12),
                Expanded(
                  child: _stat(
                      theme, Icons.favorite_border, '8', 'Placed this month'),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Incoming requests: only the top one
            Row(
              children: [
                Expanded(
                  child: Text('Incoming requests',
                      style: theme.textTheme.titleLarge),
                ),
                TextButton(
                  onPressed: _openRequests,
                  child: const Text('See all'),
                ),
              ],
            ),
            if (receivedRequests.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Center(
                  child: Text("You're all caught up",
                      style: theme.textTheme.bodySmall),
                ),
              )
            else
              RequestCard(
                request: receivedRequests.first,
                onAccept: () => _answer(receivedRequests.first, 'Accepted'),
                onDecline: () => _answer(receivedRequests.first, 'Declined'),
              ),
            const SizedBox(height: 18),

            // Active listings
            Row(
              children: [
                Expanded(
                  child: Text('Active listings',
                      style: theme.textTheme.titleLarge),
                ),
                TextButton.icon(
                  onPressed: _post,
                  icon: widget.plus
                      ? const SizedBox.shrink()
                      : const Icon(Icons.lock_outline, size: 14),
                  label: const Text('Post an animal'),
                ),
              ],
            ),
            const SizedBox(height: 8),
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

  // ---------- plan cards ----------

  Widget _freeCard(ThemeData theme) {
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
          Text('FREE PLAN',
              style: theme.textTheme.labelSmall?.copyWith(
                color: _orange,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
              )),
          const SizedBox(height: 6),
          Text('2 of 2 free animals used',
              style: theme.textTheme.titleLarge?.copyWith(color: Colors.white)),
          const SizedBox(height: 10),
          const LinearProgressIndicator(
            value: 1,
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
                  Text('Subscribe for 3 or more animals',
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

  Widget _plusCard(ThemeData theme) {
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
                child: Text('COMMUNITY PLUS',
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
                    Text('Active',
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
          Text('Community Plus \u2014 Active',
              style: theme.textTheme.titleLarge?.copyWith(color: Colors.white)),
          const SizedBox(height: 2),
          Text('Unlimited animals \u00b7 Renews 12 June 2025',
              style: theme.textTheme.bodySmall?.copyWith(color: Colors.white70)),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: _openPlans,
            child: Text('Manage subscription \u203a',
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