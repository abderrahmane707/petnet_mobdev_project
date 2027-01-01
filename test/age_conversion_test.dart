// Protects animal age number+unit conversion, round-tripping to canonical
// storage strings, validation, localized display text, and age filters.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/core/utils/age_utils.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_age_text.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

Animal _animalWithAge(String id, String ageLabel) => Animal(
      id: id,
      name: id,
      species: 'Cat',
      sex: 'Female',
      size: 'Small',
      ageLabel: ageLabel,
      distanceKm: 1,
      image: '',
      shelterName: 'Shelter',
      location: 'Alger',
    );

void main() {
  group('Canonical age conversion round-trip', () {
    test('converts number + unit to canonical value and parses back identically',
        () {
      const samples = [
        AnimalAge(1, AgeUnit.months),
        AnimalAge(6, AgeUnit.months),
        AnimalAge(1, AgeUnit.years),
        AnimalAge(2, AgeUnit.years),
        AnimalAge(1.5, AgeUnit.years),
        AnimalAge(12, AgeUnit.months),
      ];
      for (final age in samples) {
        final canonical = formatCanonicalAge(age);
        final parsed = parseAnimalAge(canonical);
        expect(parsed, age, reason: 'Failed round-trip for $canonical');
      }
      expect(formatCanonicalAge(const AnimalAge(1, AgeUnit.months)), '1 month');
      expect(
        formatCanonicalAge(const AnimalAge(6, AgeUnit.months)),
        '6 months',
      );
      expect(formatCanonicalAge(const AnimalAge(1, AgeUnit.years)), '1 year');
      expect(formatCanonicalAge(const AnimalAge(2, AgeUnit.years)), '2 years');
    });

    test('computes fractional years and normalizes Arabic/Persian digits', () {
      expect(ageInYears('6 months'), closeTo(0.5, 1e-6));
      expect(ageInYears('2 years'), closeTo(2.0, 1e-6));
      expect(ageInYears('١٫٥ سنة'), closeTo(1.5, 1e-6));
      expect(ageInYears('۲ سال') , isNull); // unsupported unit
      expect(normalizeAgeDigits('١٢٫٥'), '12.5');
      expect(normalizeAgeDigits('٣,٥'), '3.5');
    });

    test('rejects invalid, empty, zero, negative, and out-of-range values', () {
      expect(validateAnimalAgeInput('', AgeUnit.years), AgeValidationError.empty);
      expect(
        validateAnimalAgeInput('   ', AgeUnit.months),
        AgeValidationError.empty,
      );
      expect(
        validateAnimalAgeInput('0', AgeUnit.years),
        AgeValidationError.invalidNumber,
      );
      expect(
        validateAnimalAgeInput('-2', AgeUnit.years),
        AgeValidationError.invalidNumber,
      );
      expect(
        validateAnimalAgeInput('1.25', AgeUnit.years),
        AgeValidationError.invalidNumber,
      );
      expect(
        validateAnimalAgeInput('31', AgeUnit.years),
        AgeValidationError.outOfRange,
      );
      expect(
        validateAnimalAgeInput('100', AgeUnit.months),
        AgeValidationError.outOfRange,
      );
      expect(validateCanonicalAge(''), AgeValidationError.empty);
      expect(validateCanonicalAge('old'), AgeValidationError.invalidNumber);
      expect(validateCanonicalAge('40 years'), AgeValidationError.outOfRange);
      expect(validateCanonicalAge('2 years'), isNull);
    });
  });

  group('animalAgeText display text', () {
    testWidgets('renders localized singular, plural, and decimal ages',
        (tester) async {
      late String enOneYear;
      late String enSixMonths;
      late String enDecimal;
      late String enFallback;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              enOneYear = animalAgeText(context, '1 year');
              enSixMonths = animalAgeText(context, '6 months');
              enDecimal = animalAgeText(context, '1.5 years');
              enFallback = animalAgeText(context, 'Unknown age');
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(enOneYear, '1 year');
      expect(enSixMonths, '6 months');
      expect(enDecimal, '1.5 years');
      expect(enFallback, 'Unknown age');
    });

    testWidgets('renders Arabic dual/plural age display text', (tester) async {
      late String arTwoYears;
      late String arOneMonth;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              arTwoYears = animalAgeText(context, '2 years');
              arOneMonth = animalAgeText(context, '1 month');
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(arTwoYears, 'سنتان');
      expect(arOneMonth, 'شهر واحد');
    });
  });

  group('SearchFilters age filters', () {
    test('matches baby, young, adult, senior groups and min/max range', () {
      final baby = _animalWithAge('baby', '4 months');
      final young = _animalWithAge('young', '1 year');
      final adult = _animalWithAge('adult', '3 years');
      final senior = _animalWithAge('senior', '8 years');
      final invalid = _animalWithAge('invalid', 'n/a');

      expect(
        const SearchFilters(ageGroup: 'Baby · under 6 months')
            .apply([baby, young, adult, senior, invalid])
            .map((a) => a.id),
        ['baby'],
      );
      expect(
        const SearchFilters(ageGroup: 'Young')
            .apply([baby, young, adult, senior, invalid])
            .map((a) => a.id),
        ['young'],
      );
      expect(
        const SearchFilters(ageGroup: 'Adult')
            .apply([baby, young, adult, senior, invalid])
            .map((a) => a.id),
        ['adult'],
      );
      expect(
        const SearchFilters(ageGroup: 'Senior')
            .apply([baby, young, adult, senior, invalid])
            .map((a) => a.id),
        ['senior'],
      );
      expect(
        const SearchFilters(ageMin: 1, ageMax: 4)
            .apply([baby, young, adult, senior, invalid])
            .map((a) => a.id),
        ['young', 'adult'],
      );
    });
  });
}
