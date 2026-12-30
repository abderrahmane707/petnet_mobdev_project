import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/database/mock_data.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';

/// Page 22 - Owner limit reached (bottom sheet).
/// Called from PostAnimalScreen when the owner is at the limit.
void showOwnerLimitSheet(BuildContext screenContext) {
  showModalBottomSheet(
    context: screenContext,
    showDragHandle: false, // we draw our own handle (avoids a double line)
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      return Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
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
            const SizedBox(height: 20),
            Image.asset(
              'assets/images/cat_sleeping.png',
              height: 100,
              errorBuilder: (_, _, _) =>
                  const Icon(Icons.pets, size: 70, color: AppColors.primary),
            ),
            const SizedBox(height: 12),
            Text(AppLocalizations.of(sheetContext)!.tr_limit(ownerLimit),
                style: theme.textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              AppLocalizations.of(sheetContext)!.tr_limit_body,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 20),
            CustomButton(
              label: AppLocalizations.of(sheetContext)!.tr_go_animals,
              onPressed: () {
                Navigator.pop(sheetContext); // close the sheet
                Navigator.pop(screenContext); // leave Post an animal
              },
            ),
            TextButton(
              onPressed: () => Navigator.pop(sheetContext),
              child: Text(AppLocalizations.of(sheetContext)!.tr_close),
            ),
          ],
        ),
      );
    },
  );
}