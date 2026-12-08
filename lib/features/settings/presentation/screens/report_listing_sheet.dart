import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';

/// Page 31 - Report listing (bottom sheet)
void showReportListingSheet(BuildContext screenContext) {
  const reasons = [
    'Fake listing',
    'Wrong information',
    'Inappropriate content',
    'Other',
  ];
  var selected = 0;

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
                      child: Text('Report listing',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(sheetContext),
                      child: const Text('Cancel'),
                    ),
                  ],
                ),
                Text(
                  "Your report is confidential. Help us understand what's wrong.",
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
                                Text(reasons[i],
                                    style: theme.textTheme.bodyMedium),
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
                  child: Text('More details (optional)',
                      style: theme.textTheme.titleSmall),
                ),
                const SizedBox(height: 8),
                TextField(
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Tell us what you noticed...',
                  ),
                ),
                const SizedBox(height: 16),

                CustomButton(
                  label: 'Send report',
                  kind: ButtonKind.destructive,
                  onPressed: () {
                    Navigator.pop(sheetContext);
                    ScaffoldMessenger.of(screenContext).showSnackBar(
                      const SnackBar(content: Text('Report sent')),
                    );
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