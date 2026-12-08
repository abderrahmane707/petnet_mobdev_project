import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/database/mock_data.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/coming_soon.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/features/requests/presentation/screens/dashboard_screen.dart';

/// Page 28 - Subscription request
class SubscriptionRequestScreen extends StatefulWidget {
  const SubscriptionRequestScreen({super.key});

  @override
  State<SubscriptionRequestScreen> createState() =>
      _SubscriptionRequestScreenState();
}

class _SubscriptionRequestScreenState extends State<SubscriptionRequestScreen> {
  static const _brown = Color(0xFF4B2A1B);
  static const _orange = Color(0xFFE07B39);

  static const _methods = [
    ('Ba', 'BaridiMob', 'Transfer details shown next'),
    ('CC', 'CCP transfer', 'Transfer details shown next'),
    ('Ca', 'Cash at partner', 'Selected partner locations'),
  ];

  int _method = 0;

  void _submit() {
    shelterHasPlus = true; // the dashboard now shows Community Plus
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Subscription request sent (demo only)')),
    );
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const DashboardScreen(plus: true)),
      (route) => route.isFirst,
    );
  }

  Widget _methodCard(ThemeData theme, int i) {
    final m = _methods[i];
    final selected = _method == i;
    return GestureDetector(
      onTap: () => setState(() => _method = i),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFE9D4BD),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(m.$1,
                  style: theme.textTheme.titleSmall
                      ?.copyWith(color: AppColors.brown)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(m.$2, style: theme.textTheme.titleSmall),
                  Text(m.$3, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: selected ? AppColors.primary : AppColors.border,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: true,
        onTap: (i) => navigateToTab(context, i, role: 'shelter'),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          children: [
            Row(
              children: [
                RoundIconButton(
                  icon: Icons.chevron_left,
                  onTap: () => Navigator.maybePop(context),
                ),
                Expanded(
                  child: Text('Subscription request',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge),
                ),
                const SizedBox(width: 44),
              ],
            ),
            const SizedBox(height: 16),

            // Chosen plan
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _brown,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Community Plus',
                            style: theme.textTheme.titleLarge
                                ?.copyWith(color: Colors.white)),
                        Text('1,200 DA / month',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: _orange,
                              fontWeight: FontWeight.w700,
                            )),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.maybePop(context), // page 27
                    child: const Text('Change',
                        style: TextStyle(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        )),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            Text('Choose payment method', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            for (var i = 0; i < _methods.length; i++) _methodCard(theme, i),
            const SizedBox(height: 4),

            // Payment reference
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('PAYMENT REFERENCE',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                        letterSpacing: 1,
                      )),
                  const SizedBox(height: 4),
                  Text('PN-2025-0418', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Please include this reference with your transfer so we can confirm it quickly.',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Upload receipt (cosmetic)
            GestureDetector(
              onTap: () => comingSoon(context, 'Upload receipt'),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.file_upload_outlined,
                        color: AppColors.primary),
                    const SizedBox(height: 4),
                    Text('Upload payment receipt',
                        style: theme.textTheme.labelMedium
                            ?.copyWith(color: AppColors.primary)),
                    Text('JPG, PNG or PDF', style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Waiting box
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.pendingSoft,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.pendingBorder),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.schedule,
                      size: 18, color: AppColors.pending),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Waiting for confirmation',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: AppColors.pending,
                              fontWeight: FontWeight.w700,
                            )),
                        Text(
                          'Most payments are reviewed within one business day.',
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: AppColors.pending),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            CustomButton(label: 'Submit request', onPressed: _submit),
          ],
        ),
      ),
    );
  }
}