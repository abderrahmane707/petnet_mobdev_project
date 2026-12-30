
import 'package:petnet_mobdev_project/core/utils/message_translator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/bottom_nav_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/my_confirmation_dialog.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/core/router/nav_helper.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'help_screen.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/presentation/screens/welcome_screen.dart';
import 'package:petnet_mobdev_project/features/auth/presentation/widgets/delete_account_dialog.dart';
import 'package:petnet_mobdev_project/features/messages/presentation/screens/notifications_screen.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_state.dart';

/// Page 29 - Settings
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // code -> name shown to the user
  static const _languageNames = {
    'en': 'English',
    'fr': 'Fran\u00e7ais',
    'ar': '\u0627\u0644\u0639\u0631\u0628\u064a\u0629',
  };

  void _open(Widget screen) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

  // Language is changed right here (bottom sheet), no other page opens.
  void _pickLanguage() {
    final cubit = context.read<SettingsCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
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
                l10n.settings_choose_language,
                style: Theme.of(sheetContext).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              for (final e in _languageNames.entries)
                ListTile(
                  title: Text(e.value),
                  trailing: e.key == context.read<SettingsCubit>().state.language
                      ? const Icon(Icons.check, color: AppColors.green)
                      : null,
                  onTap: () async {
                    final result = await cubit.setLanguage(e.key);
                    if (!sheetContext.mounted) return;
                    Navigator.pop(sheetContext);
                    if (!result.state) {
                      MySnackBar.showOn(
                        messenger,
                        result.message.isEmpty
                            ? l10n.settings_language_error
                            : translateMessage(context, result.message),
                        isError: true,
                      );
                    }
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
    final l10n = AppLocalizations.of(context)!;
    final SettingsState settings = context.watch<SettingsCubit>().state;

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
            Center(
              child: Text(l10n.settings_title, style: theme.textTheme.titleLarge),
            ),
            const SizedBox(height: 16),

            _card(theme, l10n.settings_section_preferences, [
              _tile(
                theme,
                Icons.chat_bubble_outline,
                l10n.settings_language,
                value: _languageNames[settings.language] ?? 'English',
                onTap: _pickLanguage,
              ),
              const Divider(height: 1),
              _tile(
                theme,
                Icons.notifications_none,
                l10n.settings_notifications,
                onTap: () => _open(const NotificationsScreen()),
              ),
              const Divider(height: 1),
              _switchRow(
                theme,
                l10n.settings_push,
                settings.push,
                (v) => context.read<SettingsCubit>().setPush(v),
              ),
              _switchRow(
                theme,
                l10n.settings_previews,
                settings.previews,
                (v) => context.read<SettingsCubit>().setPreviews(v),
              ),
            ]),

            _card(theme, l10n.settings_section_support, [
              _tile(
                theme,
                Icons.lock_outline,
                l10n.settings_privacy,
                onTap: () => _open(const HelpScreen(topic: HelpTopic.privacy)),
              ),
              const Divider(height: 1),
              _tile(
                theme,
                Icons.chat_bubble_outline,
                l10n.settings_help,
                onTap: () => _open(const HelpScreen(topic: HelpTopic.help)),
              ),
              const Divider(height: 1),
              _tile(
                theme,
                Icons.pets,
                l10n.settings_about,
                onTap: () => _open(const HelpScreen(topic: HelpTopic.about)),
              ),
            ]),

            _card(theme, l10n.settings_section_account, [
              _tile(
                theme,
                Icons.person_outline,
                l10n.settings_logout,
                onTap: () async {
                  final authCubit = context.read<AuthCubit>();
                  final navigator = Navigator.of(context);
                  var signedOut = false;
                  await MyConfirmationDialog.show(
                    context,
                    dialogType: 'danger',
                    title: l10n.settings_logout,
                    message: l10n.settings_logout_confirm_msg,
                    confirmLabel: l10n.settings_logout,
                    onConfirm: () async {
                      final result = await authCubit.signOut();
                      signedOut = result.state;
                      return result;
                    },
                  );
                  if (signedOut && mounted) {
                    navigator.pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                      (route) => false,
                    );
                  }
                },
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () async {
                    final navigator = Navigator.of(context);
                    final deleted = await DeleteAccountDialog.show(context);
                    if (deleted && mounted) {
                      navigator.pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (_) => const WelcomeScreen(),
                        ),
                        (route) => false,
                      );
                    }
                  },
                  child: Text(l10n.settings_delete_account),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}