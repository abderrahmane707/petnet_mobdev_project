import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'subscription_request_screen.dart';

/// Page 27 - Choose your plan
class ChoosePlanScreen extends StatelessWidget {
  const ChoosePlanScreen({super.key});

  static const _brown = Color(0xFF4B2A1B);
  static const _orange = Color(0xFFE07B39);

  Widget _feature(ThemeData theme, String text, {bool dark = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.check_circle, size: 18, color: AppColors.green),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: dark ? Colors.white : null),
            ),
          ),
        ],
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
                  child: Text('Choose your plan',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge),
                ),
                const SizedBox(width: 44),
              ],
            ),
            const SizedBox(height: 10),
            Text('Simple support for people doing big-hearted work.',
                textAlign: TextAlign.center, style: theme.textTheme.bodySmall),
            const SizedBox(height: 16),

            // Free plan
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('FREE',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.green,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      )),
                  const SizedBox(height: 4),
                  Text('Community Basics', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('0 DA',
                          style: theme.textTheme.headlineSmall
                              ?.copyWith(color: AppColors.primary)),
                      const SizedBox(width: 4),
                      Text('/ month', style: theme.textTheme.bodySmall),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _feature(theme, 'Up to 5 active listings'),
                  _feature(theme, 'Receive adoption requests'),
                  _feature(theme, 'Community profile'),
                  const SizedBox(height: 6),
                  // "Current plan": no action
                  CustomButton(
                    label: 'Current plan',
                    kind: ButtonKind.secondary,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Community Plus
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    color: _brown,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('COMMUNITY PLUS',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.green,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                            )),
                        const SizedBox(height: 4),
                        Text('More reach, more rescues',
                            style: theme.textTheme.titleLarge
                                ?.copyWith(color: Colors.white)),
                        const SizedBox(height: 6),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('1,200 DA',
                                style: theme.textTheme.headlineSmall
                                    ?.copyWith(color: _orange)),
                            const SizedBox(width: 4),
                            Text('/ month',
                                style: theme.textTheme.bodySmall
                                    ?.copyWith(color: Colors.white70)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _feature(theme, 'Unlimited active listings', dark: true),
                        _feature(theme, 'Priority search placement', dark: true),
                        _feature(theme, 'Shelter dashboard & insights',
                            dark: true),
                        _feature(theme, 'Verified partner highlight', dark: true),
                        const SizedBox(height: 6),
                        CustomButton(
                          label: 'Choose Community Plus',
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SubscriptionRequestScreen(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: const BoxDecoration(
                        color: _orange,
                        borderRadius:
                            BorderRadius.only(bottomLeft: Radius.circular(12)),
                      ),
                      child: Text('MOST LOVED',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          )),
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