import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'choose_plan_screen.dart';

/// Page 26 - Free plan limit reached (bottom sheet)
void showFreePlanLimitSheet(BuildContext screenContext) {
  showModalBottomSheet(
    context: screenContext,
    isScrollControlled: true, // lets the sheet be as tall as its content
    showDragHandle: false, // we draw our own handle (avoids a double line)
    useSafeArea: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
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
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.pets, size: 60, color: AppColors.primary),
              ),
              const SizedBox(height: 10),
              Text('Free plan limit reached',
                  style: theme.textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(
                'Subscribe to post 3 or more animals and manage all requests.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Text('500 DZD',
                  style: theme.textTheme.headlineSmall
                      ?.copyWith(color: AppColors.primary)),
              Text('per month', style: theme.textTheme.bodySmall),
              const SizedBox(height: 16),
              CustomButton(
                label: 'See plans',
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
                child: const Text('Not now'),
              ),
            ],
          ),
        ),
      );
    },
  );
}