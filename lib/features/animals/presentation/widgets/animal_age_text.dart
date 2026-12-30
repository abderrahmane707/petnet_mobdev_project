import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:petnet_mobdev_project/core/utils/age_utils.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Returns a localized display string for a canonical or legacy [rawAge] value
/// using ARB ICU plural rules in the active locale.
///
/// Falls back to the trimmed [rawAge] if it cannot be parsed.
String animalAgeText(BuildContext context, String rawAge) {
  final trimmed = rawAge.trim();
  if (trimmed.isEmpty) return '';
  final parsed = parseAnimalAge(trimmed);
  if (parsed == null) return trimmed;

  final l10n = AppLocalizations.of(context)!;
  if (parsed.isWholeNumber) {
    final count = parsed.intValue;
    return switch (parsed.unit) {
      AgeUnit.months => l10n.age_months_count(count),
      AgeUnit.years => l10n.age_years_count(count),
    };
  }

  final locale = Localizations.localeOf(context).toLanguageTag();
  final formatted = NumberFormat('0.#', locale).format(parsed.value);
  return switch (parsed.unit) {
    AgeUnit.months => l10n.age_months_decimal(formatted),
    AgeUnit.years => l10n.age_years_decimal(formatted),
  };
}

/// Maps an [AgeValidationError] to a localized validation message.
String? localizedAgeValidationError(
  AppLocalizations l10n,
  AgeValidationError? error,
) {
  return switch (error) {
    null => null,
    AgeValidationError.empty => l10n.age_error_required,
    AgeValidationError.invalidNumber => l10n.age_error_invalid,
    AgeValidationError.outOfRange => l10n.age_error_out_of_range,
  };
}
