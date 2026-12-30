import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/features/settings/data/repositories/reports_repository.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';

/// Page 31 - Report listing (bottom sheet)
void showReportListingSheet(BuildContext screenContext,
    {String animalId = ''}) {
  // Stored in English so the admin reads one language.
  const codes = [
    'Fake listing',
    'Wrong information',
    'Inappropriate content',
    'Other',
  ];
  var selected = 0;
  var sending = false;
  var details = '';

  showModalBottomSheet(
    context: screenContext,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: false,
    backgroundColor: AppColors.background,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      final l10n = AppLocalizations.of(sheetContext)!;
      final reasons = [
        l10n.report_reason_fake,
        l10n.report_reason_wrong,
        l10n.report_reason_inappropriate,
        l10n.report_reason_other,
      ];
      return StatefulBuilder(
        builder: (context, setSheetState) => SafeArea(
          top: false,
          child: SingleChildScrollView(
            // keeps the content above the keyboard
            padding: EdgeInsets.fromLTRB(
              20,
              12,
              20,
              16 + MediaQuery.of(sheetContext).viewInsets.bottom,
            ),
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
                const SizedBox(height: 12),
                Row(
                  children: [
                    const SizedBox(width: 64),
                    Expanded(
                      child: Text(l10n.report_title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(sheetContext),
                      child: Text(l10n.report_cancel),
                    ),
                  ],
                ),
                Text(
                  l10n.report_subtitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 12),

                // Reasons
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      for (var i = 0; i < reasons.length; i++) ...[
                        InkWell(
                          onTap: () => setSheetState(() => selected = i),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                            child: Row(
                              children: [
                                Icon(
                                  selected == i
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  size: 20,
                                  color: selected == i
                                      ? AppColors.urgent
                                      : AppColors.border,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(reasons[i],
                                      style: theme.textTheme.bodyMedium),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (i < reasons.length - 1) const Divider(height: 1),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(l10n.report_details_label,
                      style: theme.textTheme.titleSmall),
                ),
                const SizedBox(height: 8),
                TextField(
                  maxLines: 3,
                  maxLength: 500,
                  onChanged: (v) => details = v,
                  decoration: InputDecoration(
                    hintText: l10n.report_details_hint,
                  ),
                ),
                const SizedBox(height: 16),

                CustomButton(
                  label: l10n.report_send,
                  kind: ButtonKind.destructive,
                  onPressed: () async {
                    if (sending) return;
                    sending = true;
                    final messenger = ScaffoldMessenger.of(screenContext);
                    final result = await ReportsRepository().send(
                      animalId: animalId,
                      reason: codes[selected],
                      details: details,
                    );
                    sending = false;
                    final done = result == ReportResult.sent ||
                        result == ReportResult.queued;
                    if (done && sheetContext.mounted) {
                      Navigator.pop(sheetContext);
                    }
                    messenger.showSnackBar(SnackBar(
                      content: Text(switch (result) {
                        ReportResult.sent => l10n.report_sent,
                        ReportResult.queued => l10n.report_queued,
                        ReportResult.signedOut => l10n.report_sign_in,
                        ReportResult.failed => l10n.report_failed,
                      }),
                    ));
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}