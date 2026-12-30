import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Use this for any button whose screen does not exist yet.
void comingSoon(BuildContext context, [String? feature]) {
  final l10n = AppLocalizations.of(context);
  final message = feature == null
      ? (l10n?.coming_soon_generic ?? 'Coming soon')
      : (l10n?.coming_soon_feature(feature) ?? '$feature - coming soon');
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.brown,
        duration: const Duration(milliseconds: 1600),
      ),
    );
}