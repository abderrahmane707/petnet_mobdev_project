import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/coming_soon.dart';
import '../widgets/nav_helper.dart';
import 'components_screen.dart';
import 'help_screen.dart';
import 'login_screen.dart';
import 'welcome_screen.dart';

/// Page 29 - Settings
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _push = true;
  bool _previews = true;

  void _open(Widget screen) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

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
          Text(label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppColors.textSecondary,
                letterSpacing: 1,
              )),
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
    VoidCallback? onLongPress,
  }) {
    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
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
      ThemeData theme, String title, bool value, ValueChanged<bool> onChanged) {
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
                value: 'Fran\u00e7ais',
                onTap: () => _open(const WelcomeScreen()), // page 2
              ),
              const Divider(height: 1),
              _tile(
                theme,
                Icons.notifications_none,
                'Notifications',
                onTap: () => comingSoon(context, 'Notifications'),
              ),
              const Divider(height: 1),
              _switchRow(theme, 'Push notifications', _push,
                  (v) => setState(() => _push = v)),
              _switchRow(theme, 'Message previews', _previews,
                  (v) => setState(() => _previews = v)),
            ]),

            _card(theme, 'SUPPORT & LEGAL', [
              _tile(theme, Icons.lock_outline, 'Privacy',
                  onTap: () => _open(const HelpScreen())),
              const Divider(height: 1),
              _tile(theme, Icons.chat_bubble_outline, 'Help center',
                  onTap: () => _open(const HelpScreen())),
              const Divider(height: 1),
              _tile(
                theme,
                Icons.pets,
                'About PetNet',
                onTap: () => _open(const HelpScreen()),
                // developer shortcut: UI components gallery (page 32)
                onLongPress: () => _open(const ComponentsScreen()),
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