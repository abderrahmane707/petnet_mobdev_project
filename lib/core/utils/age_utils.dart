/// Supported units for structured animal age values.
enum AgeUnit {
  months,
  years;

  /// Canonical English storage key (`'months'` or `'years'`).
  String get key => name;

  static AgeUnit? fromKey(String? raw) {
    switch (raw?.trim().toLowerCase()) {
      case 'month':
      case 'months':
      case 'mo':
      case 'mos':
      case 'm':
      case 'mois':
      case 'شهر':
      case 'شهران':
      case 'شهرين':
      case 'أشهر':
      case 'اشهر':
      case 'شهور':
        return AgeUnit.months;
      case 'year':
      case 'years':
      case 'yr':
      case 'yrs':
      case 'y':
      case 'an':
      case 'ans':
      case 'année':
      case 'années':
      case 'annee':
      case 'annees':
      case 'سنة':
      case 'سنه':
      case 'سنتان':
      case 'سنتين':
      case 'سنوات':
      case 'عام':
      case 'عامان':
      case 'عامين':
      case 'أعوام':
      case 'اعوام':
        return AgeUnit.years;
      default:
        return null;
    }
  }
}

/// Language-independent representation of an animal's age (`value` + `unit`).
class AnimalAge {
  final double value;
  final AgeUnit unit;

  const AnimalAge(this.value, this.unit);

  /// Age converted to fractional years for cross-locale filtering and sorting.
  double get inYears => unit == AgeUnit.years ? value : value / 12.0;

  /// True when [value] has no fractional part (e.g. `2`, `8.0`).
  bool get isWholeNumber => value == value.roundToDouble();

  /// Integer value when [isWholeNumber] is true.
  int get intValue => value.round();

  /// Formatted numeric part without trailing `.0` (e.g. `"2"` or `"1.5"`).
  String get formattedNumber =>
      isWholeNumber ? value.round().toString() : value.toStringAsFixed(1);

  /// Canonical language-independent storage string compatible with legacy rows
  /// and existing validators (`"1 month"`, `"8 months"`, `"1 year"`, `"2 years"`).
  String get canonical => formatCanonicalAge(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnimalAge &&
          other.unit == unit &&
          (other.value - value).abs() < 1e-6;

  @override
  int get hashCode => Object.hash(value.toStringAsFixed(2), unit);

  @override
  String toString() => canonical;
}

/// Validation result codes for structured age input.
enum AgeValidationError { empty, invalidNumber, outOfRange }

/// Maximum allowed value per unit (keeps canonical strings compatible with
/// 1–2 digit regex checks such as `^\d{1,2}(\.\d)?\s*(month|months|year|years)$`).
const double kMaxAgeYears = 30;
const double kMaxAgeMonths = 99;

/// Converts Arabic-Indic (`٠-٩`) and Extended Arabic-Indic (`۰-۹`) digits to
/// ASCII digits (`0-9`) and normalizes decimal separators (`٫`, `,`) to `.`.
String normalizeAgeDigits(String input) {
  const arabicIndic = '٠١٢٣٤٥٦٧٨٩';
  const extArabicIndic = '۰۱۲۳۴۵۶۷۸۹';
  final buffer = StringBuffer();
  for (final rune in input.runes) {
    final ch = String.fromCharCode(rune);
    final idx1 = arabicIndic.indexOf(ch);
    if (idx1 != -1) {
      buffer.write(idx1);
      continue;
    }
    final idx2 = extArabicIndic.indexOf(ch);
    if (idx2 != -1) {
      buffer.write(idx2);
      continue;
    }
    if (ch == '٫' || ch == ',') {
      buffer.write('.');
      continue;
    }
    buffer.write(ch);
  }
  return buffer.toString();
}

/// Formats an [AnimalAge] into the canonical English string stored in SQLite
/// and Firestore (e.g. `"2 years"`, `"1 year"`, `"6 months"`, `"1 month"`).
String formatCanonicalAge(AnimalAge age) {
  final number = age.formattedNumber;
  final isSingular = age.isWholeNumber && age.intValue == 1;
  final unitLabel = switch (age.unit) {
    AgeUnit.months => isSingular ? 'month' : 'months',
    AgeUnit.years => isSingular ? 'year' : 'years',
  };
  return '$number $unitLabel';
}

/// Parses canonical (`"2 years"`, `"6 months"`) and legacy/localized age
/// strings in English, French, or Arabic into an [AnimalAge].
///
/// Returns `null` when [raw] is empty, invalid, or non-positive.
AnimalAge? parseAnimalAge(String? raw) {
  if (raw == null) return null;
  final normalized = normalizeAgeDigits(raw)
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'\s+'), ' ');
  if (normalized.isEmpty) return null;

  // Handle standalone Arabic singular/dual forms without digits.
  switch (normalized) {
    case 'سنة':
    case 'سنه':
    case 'عام':
    case 'سنة واحدة':
    case 'عام واحد':
      return const AnimalAge(1, AgeUnit.years);
    case 'سنتان':
    case 'سنتين':
    case 'عامان':
    case 'عامين':
      return const AnimalAge(2, AgeUnit.years);
    case 'شهر':
    case 'شهر واحد':
      return const AnimalAge(1, AgeUnit.months);
    case 'شهران':
    case 'شهرين':
      return const AnimalAge(2, AgeUnit.months);
  }

  final match = RegExp(r'^(\d+(?:\.\d+)?)\s*([^\d\s]+)$').firstMatch(normalized);
  if (match == null) return null;

  final value = double.tryParse(match.group(1)!);
  if (value == null || value <= 0) return null;

  final unit = AgeUnit.fromKey(match.group(2));
  if (unit == null) return null;

  return AnimalAge(value, unit);
}

/// Returns the age in fractional years, or `null` if [raw] cannot be parsed.
double? ageInYears(String? raw) => parseAnimalAge(raw)?.inYears;

/// Validates the numeric input for a given [unit].
///
/// Returns `null` when valid, otherwise an [AgeValidationError] code.
AgeValidationError? validateAnimalAgeInput(String? numberText, AgeUnit unit) {
  final normalized = normalizeAgeDigits(numberText ?? '').trim();
  if (normalized.isEmpty) return AgeValidationError.empty;

  if (!RegExp(r'^\d+(?:\.\d)?$').hasMatch(normalized)) {
    return AgeValidationError.invalidNumber;
  }

  final value = double.tryParse(normalized);
  if (value == null || value <= 0) {
    return AgeValidationError.invalidNumber;
  }

  final max = unit == AgeUnit.months ? kMaxAgeMonths : kMaxAgeYears;
  if (value > max) {
    return AgeValidationError.outOfRange;
  }

  return null;
}

/// Parses and validates a canonical/legacy age string.
AgeValidationError? validateCanonicalAge(String? raw) {
  if (raw == null || raw.trim().isEmpty) return AgeValidationError.empty;
  final parsed = parseAnimalAge(raw);
  if (parsed == null) return AgeValidationError.invalidNumber;
  return validateAnimalAgeInput(parsed.formattedNumber, parsed.unit);
}
