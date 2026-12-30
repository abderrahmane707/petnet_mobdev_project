import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/config/plan_config.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'choose_plan_screen.dart';

/// Page 26 - Free plan limit reached (bottom sheet)
void showFreePlanLimitSheet(BuildContext screenContext) {
  showModalBottomSheet(
    context: screenContext,
    isScrollControlled: true,
    showDragHandle: false,
    useSafeArea: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      final l10n = AppLocalizations.of(sheetContext)!;
      return SafeArea(
        top: false,
        child: SingleChildScrollView(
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
              Image.asset(
                'assets/images/cats_published.png',
                height: 72,
                errorBuilder: (_, _, _) =>
                    const Icon(Icons.pets, size: 60, color: AppColors.primary),
              ),
              const SizedBox(height: 10),
              Text(l10n.limit_sheet_title, style: theme.textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                l10n.limit_sheet_body(PlanConfig.freeShelterLimit + 1),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Text(
                PlanConfig.formattedPriceDa,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(color: AppColors.primary),
              ),
              Text(l10n.limit_sheet_per_month,
                  style: theme.textTheme.bodySmall),
              const SizedBox(height: 16),
              CustomButton(
                label: l10n.limit_sheet_see_plans,
                onPressed: () {
                  Navigator.pop(sheetContext);
                  Navigator.push(
                    screenContext,
                    MaterialPageRoute(
                        builder: (_) => const ChoosePlanScreen()),
                  );
                },
              ),
              TextButton(
                onPressed: () => Navigator.pop(sheetContext),
                child: Text(l10n.limit_sheet_not_now),
              ),
            ],
          ),
        ),
      );
    },
  );
}
