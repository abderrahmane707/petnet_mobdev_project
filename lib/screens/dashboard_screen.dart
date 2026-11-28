import 'package:flutter/material.dart';

import '../data/dummy_animals.dart';
import '../data/mock_data.dart';
import '../theme/app_colors.dart';
import '../widgets/animal_card.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/coming_soon.dart';
import '../widgets/custom_button.dart';
import '../widgets/round_icon_button.dart';
import 'post_animal_screen.dart';

/// Page 23 (plus = false) and page 24 (plus = true) - Shelter dashboard
class DashboardScreen extends StatefulWidget {
  final bool plus;
  const DashboardScreen({super.key, this.plus = false});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Copy of the mock requests, kept in memory (no database).
  // All of them are shown; answered ones are removed.
  final List<MockRequest> _requests = List.of(kMockRequests);

  void _answer(MockRequest r, String text) {
    setState(() => _requests.remove(r));
    _snack(context, text);
  }

  static const _brown = Color(0xFF4B2A1B);
  static const _orange = Color(0xFFE07B39);

  void _post(BuildContext context) {
    if (widget.plus) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PostAnimalScreen()),
      );
    } else {
      // TODO(day5): Free plan limit reached (page 26)
      comingSoon(context, 'Free plan limit');
    }
  }

  void _snack(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final animals = kAnimals.take(4).toList();

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: true,
        onTap: (i) {
          if (i == 4) {
            Navigator.maybePop(context); // back to the shelter profile
          } else {
            comingSoon(context, 'Navigation');
          }
        },
        onPost: () => _post(context),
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
                      Text(
                        'Refuge El Rifq',
                        style: theme.textTheme.headlineSmall,
                      ),
                    ],
                  ),
                ),
                RoundIconButton(
                  icon: Icons.notifications_none,
                  onTap: () => comingSoon(context, 'Notifications'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Plan card
            widget.plus ? _plusCard(context) : _freeCard(context),
            const SizedBox(height: 12),

            // Counters
            Row(
              children: [
                Expanded(
                  child: _stat(context, Icons.pets, '12', 'Active listings'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _stat(
                    context,
                    Icons.favorite_border,
                    '8',
                    'Placed this month',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Incoming requests
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Incoming requests',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                TextButton(
                  // TODO(day5): Incoming requests (page 25)
                  onPressed: () => comingSoon(context, 'Incoming requests'),
                  child: const Text('See all'),
                ),
              ],
            ),
            _requests.isEmpty
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Center(
                      child: Text(
                        "You're all caught up",
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  )
                : Column(
                    children: [
                      for (final r in _requests) ...[
                        _requestCard(context, r),
                        const SizedBox(height: 10),
                      ],
                    ],
                  ),
            const SizedBox(height: 18),

            // Active listings
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Active listings',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _post(context),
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
                // TODO(day5): Animal details (page 9)
                onTap: () => comingSoon(context, 'Animal details'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- plan cards ----------

  Widget _freeCard(BuildContext context) {
    final theme = Theme.of(context);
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
          Text(
            'FREE PLAN',
            style: theme.textTheme.labelSmall?.copyWith(
              color: _orange,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '2 of 2 free animals used',
            style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 10),
          const LinearProgressIndicator(
            value: 1,
            minHeight: 5,
            color: _orange,
            backgroundColor: Colors.white24,
          ),
          const SizedBox(height: 14),
          GestureDetector(
            // TODO(day5): Choose your plan (page 27)
            onTap: () => comingSoon(context, 'Choose your plan'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: _orange,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Subscribe for 3 or more animals',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _plusCard(BuildContext context) {
    final theme = Theme.of(context);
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
                child: Text(
                  'COMMUNITY PLUS',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: _orange,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: AppColors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check, size: 12, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      'Active',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Community Plus \u2014 Active',
            style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 2),
          Text(
            'Unlimited animals \u00b7 Renews 12 June 2025',
            style: theme.textTheme.bodySmall?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            // TODO(day5): Choose your plan (page 27)
            onTap: () => comingSoon(context, 'Choose your plan'),
            child: Text(
              'Manage subscription \u203a',
              style: theme.textTheme.labelMedium?.copyWith(
                color: _orange,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- small blocks ----------

  Widget _stat(
    BuildContext context,
    IconData icon,
    String value,
    String label,
  ) {
    final theme = Theme.of(context);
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

  Widget _requestCard(BuildContext context, MockRequest r) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFFE9D4BD),
                backgroundImage: const AssetImage('assets/images/profile.png'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r.requesterName, style: theme.textTheme.titleSmall),
                    Text(
                      'for ${r.animalName} \u00b7 ${r.type}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'New',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFEBDCC8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(r.message, style: theme.textTheme.bodySmall),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  label: 'Decline',
                  kind: ButtonKind.secondary,
                  onPressed: () => _answer(r, 'Declined'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CustomButton(
                  label: 'Accept',
                  onPressed: () => _answer(r, 'Accepted'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
