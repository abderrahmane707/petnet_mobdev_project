import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/coming_soon.dart';
import '../widgets/petnet_logo.dart';
import '../widgets/round_icon_button.dart';
import 'report_listing_sheet.dart';

/// Page 30 - Help & about
class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  // An empty answer means the row opens another screen instead of expanding.
  static const _faq = [
    (
      'How does adoption work?',
      "Send a thoughtful request from an animal's profile. The poster will contact you to arrange a safe meeting and next steps.",
    ),
    (
      'Are organizations verified?',
      'Shelters and vets are reviewed by PetNet before they get the Verified badge.',
    ),
    ('How can I report a listing?', ''),
  ];

  static const _legal = ['Terms of use', 'Full privacy policy', 'Contact PetNet'];

  int _open = 0; // index of the expanded question (-1 = none)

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
                  child: Text('Help & about',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge),
                ),
                const SizedBox(width: 44),
              ],
            ),
            const SizedBox(height: 20),
            const Center(child: PetNetLogo(size: 28)),
            const SizedBox(height: 8),
            Text(
              "A kinder network for Algeria's animals and the people who care for them.",
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 22),

            // FAQ
            Text('Frequently asked questions',
                style: theme.textTheme.titleLarge),
            const SizedBox(height: 10),
            _card([
              for (var i = 0; i < _faq.length; i++) ...[
                InkWell(
                  onTap: () {
                    if (_faq[i].$2.isEmpty) {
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
                              child: Text(_faq[i].$1,
                                  style: theme.textTheme.titleSmall),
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
                          Text(_faq[i].$2, style: theme.textTheme.bodySmall),
                        ],
                      ],
                    ),
                  ),
                ),
                if (i < _faq.length - 1) const Divider(height: 1),
              ],
            ]),
            const SizedBox(height: 22),

            // Privacy
            Text('Privacy, simply explained',
                style: theme.textTheme.titleLarge),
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
                  Text('Your trust matters.',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: AppColors.green,
                        fontWeight: FontWeight.w700,
                      )),
                  const SizedBox(height: 2),
                  Text(
                    'We only collect what PetNet needs to connect animals with safe homes. Your contact details are never sold, and precise addresses stay private until you choose to share them.',
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: AppColors.green),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            _card([
              for (var i = 0; i < _legal.length; i++) ...[
                InkWell(
                  onTap: () => comingSoon(context, _legal[i]),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Expanded(
                            child: Text(_legal[i],
                                style: theme.textTheme.titleSmall)),
                        const Icon(Icons.chevron_right,
                            size: 20, color: AppColors.brown),
                      ],
                    ),
                  ),
                ),
                if (i < _legal.length - 1) const Divider(height: 1),
              ],
            ]),
          ],
        ),
      ),
    );
  }
}