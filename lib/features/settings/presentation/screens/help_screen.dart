import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/config/app_contact.dart';
import 'package:petnet_mobdev_project/core/services/external_launcher.dart';
import 'package:petnet_mobdev_project/core/widgets/petnet_logo.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'legal_screen.dart';
import 'report_listing_sheet.dart';

/// Which part of "Help & about" to show (opened from Settings).
enum HelpTopic { help, privacy, about }

/// Page 30 - Help & about (one screen, three views)
class HelpScreen extends StatefulWidget {
  final HelpTopic topic;
  const HelpScreen({super.key, required this.topic});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  int _open = 0; // index of the expanded question (-1 = none)

  String _title(AppLocalizations l10n) => switch (widget.topic) {
        HelpTopic.help => l10n.help_title_help,
        HelpTopic.privacy => l10n.help_title_privacy,
        HelpTopic.about => l10n.help_title_about,
      };

  Widget _card(List<Widget> rows) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: rows),
    );
  }

  // ---------- Help center ----------

  List<Widget> _helpContent(ThemeData theme, AppLocalizations l10n) {
    final faq = [
      (l10n.help_faq1_q, l10n.help_faq1_a),
      (l10n.help_faq2_q, l10n.help_faq2_a),
      (l10n.help_faq3_q, ''),
    ];

    return [
      Text(l10n.help_faq_heading, style: theme.textTheme.titleLarge),
      const SizedBox(height: 10),
      _card([
        for (var i = 0; i < faq.length; i++) ...[
          InkWell(
            onTap: () {
              if (faq[i].$2.isEmpty) {
                showReportListingSheet(context); // page 31
              } else {
                setState(() => _open = _open == i ? -1 : i);
              }
            },
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child:
                            Text(faq[i].$1, style: theme.textTheme.titleSmall),
                      ),
                      Icon(
                        _open == i
                            ? Icons.keyboard_arrow_down
                            : Icons.chevron_right,
                        size: 20,
                        color: AppColors.brown,
                      ),
                    ],
                  ),
                  if (_open == i) ...[
                    const SizedBox(height: 6),
                    Text(faq[i].$2, style: theme.textTheme.bodySmall),
                  ],
                ],
              ),
            ),
          ),
          if (i < faq.length - 1) const Divider(height: 1),
        ],
      ]),
    ];
  }

  // ---------- Privacy ----------

  Future<void> _contact(AppLocalizations l10n) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await sendEmail(
      AppContact.email,
      subject: l10n.contact_email_subject,
    );
    // No mail app: show the address so it can still be written down.
    if (!result.state) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.contact_email_failed(AppContact.email))),
      );
    }
  }

  List<Widget> _privacyContent(ThemeData theme, AppLocalizations l10n) {
    final legal = [
      l10n.help_legal_terms,
      l10n.help_legal_policy,
      l10n.help_legal_contact,
    ];

    return [
      Text(l10n.help_privacy_heading, style: theme.textTheme.titleLarge),
      const SizedBox(height: 10),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.greenSoft,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.greenBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.help_privacy_card_title,
              style: theme.textTheme.labelMedium?.copyWith(
                color: AppColors.green,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              l10n.help_privacy_card_body,
              style: theme.textTheme.bodySmall?.copyWith(color: AppColors.green),
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      _card([
        for (var i = 0; i < legal.length; i++) ...[
          InkWell(
            onTap: () => i == 2
                ? _contact(l10n)
                : Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LegalScreen(
                        page: i == 0 ? LegalPage.terms : LegalPage.privacy,
                      ),
                    ),
                  ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                      child: Text(legal[i], style: theme.textTheme.titleSmall)),
                  const Icon(Icons.chevron_right,
                      size: 20, color: AppColors.brown),
                ],
              ),
            ),
          ),
          if (i < legal.length - 1) const Divider(height: 1),
        ],
      ]),
    ];
  }

  // ---------- About ----------

  List<Widget> _aboutContent(ThemeData theme, AppLocalizations l10n) {
    return [
      const Center(child: PetNetLogo(size: 28)),
      const SizedBox(height: 8),
      Text(
        l10n.help_about_tagline,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodySmall,
      ),
      const SizedBox(height: 22),
      Text(l10n.help_about_mission_title, style: theme.textTheme.titleLarge),
      const SizedBox(height: 8),
      Text(
        l10n.help_about_mission_body,
        style: theme.textTheme.bodyMedium,
      ),
      const SizedBox(height: 18),
      _card([
        Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Text(l10n.help_about_version,
                    style: theme.textTheme.titleSmall),
              ),
              Text('1.0 (MVP)', style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ]),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Row(
              children: [
                RoundIconButton(
                  icon: Icons.chevron_left,
                  onTap: () => Navigator.maybePop(context),
                ),
                Expanded(
                  child: Text(_title(l10n),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge),
                ),
                const SizedBox(width: 44),
              ],
            ),
            const SizedBox(height: 20),
            ...switch (widget.topic) {
              HelpTopic.help => _helpContent(theme, l10n),
              HelpTopic.privacy => _privacyContent(theme, l10n),
              HelpTopic.about => _aboutContent(theme, l10n),
            },
          ],
        ),
      ),
    );
  }
}