import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

enum LegalPage { terms, privacy }

/// Terms of use and Full privacy policy (static text).
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key, required this.page});
  final LegalPage page;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final sections = switch (page) {
      LegalPage.terms => [
        (l10n.legal_terms_t1, l10n.legal_terms_b1),
        (l10n.legal_terms_t2, l10n.legal_terms_b2),
        (l10n.legal_terms_t3, l10n.legal_terms_b3),
        (l10n.legal_terms_t4, l10n.legal_terms_b4),
        (l10n.legal_terms_t5, l10n.legal_terms_b5),
        ],
      LegalPage.privacy => [
        (l10n.legal_privacy_t1, l10n.legal_privacy_b1),
        (l10n.legal_privacy_t2, l10n.legal_privacy_b2),
        (l10n.legal_privacy_t3, l10n.legal_privacy_b3),
        (l10n.legal_privacy_t4, l10n.legal_privacy_b4),
        ],
    };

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
                  child: Text(
                    page == LegalPage.terms
                        ? l10n.help_legal_terms
                        : l10n.help_legal_policy,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                const SizedBox(width: 44),
              ],
            ),
            const SizedBox(height: 20),
            for (final (title, body) in sections) ...[
              Text(title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(body, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 18),
            ],
          ],
        ),
      ),
    );
  }
}
