import 'package:flutter/material.dart';

import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/coming_soon.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'help_screen.dart';
import 'package:petnet_mobdev_project/features/auth/presentation/screens/login_screen.dart';
import 'package:petnet_mobdev_project/features/messages/presentation/screens/notifications_screen.dart';

/// Page 29 - Settings
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _push = true;
  bool _previews = true;
  String _language = 'Fran\u00e7ais';

  static const _languages = [
    '\u0627\u0644\u0639\u0631\u0628\u064a\u0629',
    'Fran\u00e7ais',
  ];

  void _open(Widget screen) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

  // Language is changed right here (bottom sheet), no other page opens.
  void _pickLanguage() {
    showModalBottomSheet(
      context: context,
      showDragHandle: false,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Choose your language',
                style: Theme.of(sheetContext).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              for (final l in _languages)
                ListTile(
                  title: Text(l),
                  trailing: l == _language
                      ? const Icon(Icons.check, color: AppColors.green)
                      : null,
                  onTap: () {
                    setState(() => _language = l);
                    Navigator.pop(sheetContext);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(ThemeData theme, String label, List<Widget> rows) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: AppColors.textSecondary,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 4),
          ...rows,
        ],
      ),
    );
  }

  Widget _tile(
    ThemeData theme,
    IconData icon,
    String title, {
    String? value,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 16, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: theme.textTheme.titleSmall)),
            if (value != null) Text(value, style: theme.textTheme.bodySmall),
            const Icon(Icons.chevron_right, size: 20, color: AppColors.brown),
          ],
        ),
      ),
    );
  }

  Widget _switchRow(
    ThemeData theme,
    String title,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Row(
      children: [
        Expanded(child: Text(title, style: theme.textTheme.titleSmall)),
        Switch(
          value: value,
          onChanged: onChanged,
          activeTrackColor: AppColors.green,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      bottomNavigationBar: PetNetBottomNavBar(
        currentIndex: -1,
        showPost: showPostForRole(),
        onTap: (i) => navigateToTab(context, i),
        onPost: () => navigateToPost(context),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          children: [
            Center(child: Text('Settings', style: theme.textTheme.titleLarge)),
            const SizedBox(height: 16),

            _card(theme, 'PREFERENCES', [
              _tile(
                theme,
                Icons.chat_bubble_outline,
                'Language',
                value: _language,
                onTap: _pickLanguage,
              ),
              const Divider(height: 1),
              _tile(
                theme,
                Icons.notifications_none,
                'Notifications',
                onTap: () => _open(const NotificationsScreen()),
              ),
              const Divider(height: 1),
              _switchRow(
                theme,
                'Push notifications',
                _push,
                (v) => setState(() => _push = v),
              ),
              _switchRow(
                theme,
                'Message previews',
                _previews,
                (v) => setState(() => _previews = v),
              ),
            ]),

            _card(theme, 'SUPPORT & LEGAL', [
              _tile(
                theme,
                Icons.lock_outline,
                'Privacy',
                onTap: () => _open(const HelpScreen(topic: HelpTopic.privacy)),
              ),
              const Divider(height: 1),
              _tile(
                theme,
                Icons.chat_bubble_outline,
                'Help center',
                onTap: () => _open(const HelpScreen(topic: HelpTopic.help)),
              ),
              const Divider(height: 1),
              _tile(
                theme,
                Icons.pets,
                'About PetNet',
                onTap: () => _open(const HelpScreen(topic: HelpTopic.about)),
              ),
            ]),

            _card(theme, 'ACCOUNT', [
              _tile(
                theme,
                Icons.person_outline,
                'Log out',
                onTap: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () => comingSoon(context, 'Delete account'),
                  child: const Text('Delete account'),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
