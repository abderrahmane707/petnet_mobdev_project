import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/core/utils/age_utils.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';

Animal _animal(String id, String ageLabel) => Animal(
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
  group('parseAnimalAge', () {
    test('parses canonical English strings', () {
      expect(parseAnimalAge('1 month'), const AnimalAge(1, AgeUnit.months));
      expect(parseAnimalAge('8 months'), const AnimalAge(8, AgeUnit.months));
      expect(parseAnimalAge('1 year'), const AnimalAge(1, AgeUnit.years));
      expect(parseAnimalAge('2 years'), const AnimalAge(2, AgeUnit.years));
      expect(parseAnimalAge('1.5 years'), const AnimalAge(1.5, AgeUnit.years));
    });

    test('parses French and Arabic legacy strings and Arabic-Indic digits', () {
      expect(parseAnimalAge('6 mois'), const AnimalAge(6, AgeUnit.months));
      expect(parseAnimalAge('2 ans'), const AnimalAge(2, AgeUnit.years));
      expect(parseAnimalAge('1 an'), const AnimalAge(1, AgeUnit.years));
      expect(parseAnimalAge('٢ سنوات'), const AnimalAge(2, AgeUnit.years));
      expect(parseAnimalAge('٦ أشهر'), const AnimalAge(6, AgeUnit.months));
      expect(parseAnimalAge('سنتان'), const AnimalAge(2, AgeUnit.years));
      expect(parseAnimalAge('شهر واحد'), const AnimalAge(1, AgeUnit.months));
    });

    test('returns null for empty, invalid, or non-positive values', () {
      expect(parseAnimalAge(null), isNull);
      expect(parseAnimalAge(''), isNull);
      expect(parseAnimalAge('   '), isNull);
      expect(parseAnimalAge('0 years'), isNull);
      expect(parseAnimalAge('-2 months'), isNull);
      expect(parseAnimalAge('unknown'), isNull);
    });
  });

  group('formatCanonicalAge & validateAnimalAgeInput', () {
    test('formats singular and plural canonical strings', () {
      expect(formatCanonicalAge(const AnimalAge(1, AgeUnit.months)), '1 month');
      expect(
        formatCanonicalAge(const AnimalAge(6, AgeUnit.months)),
        '6 months',
      );
      expect(formatCanonicalAge(const AnimalAge(1, AgeUnit.years)), '1 year');
      expect(formatCanonicalAge(const AnimalAge(2, AgeUnit.years)), '2 years');
      expect(
        formatCanonicalAge(const AnimalAge(1.5, AgeUnit.years)),
        '1.5 years',
      );
    });

    test('validates numeric input and ranges', () {
      expect(validateAnimalAgeInput('', AgeUnit.years), AgeValidationError.empty);
      expect(
        validateAnimalAgeInput('0', AgeUnit.months),
        AgeValidationError.invalidNumber,
      );
      expect(
        validateAnimalAgeInput('abc', AgeUnit.years),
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
      expect(validateAnimalAgeInput('٢', AgeUnit.years), isNull);
      expect(validateAnimalAgeInput('1.5', AgeUnit.years), isNull);
      expect(validateAnimalAgeInput('6', AgeUnit.months), isNull);
    });
  });

  group('SearchFilters.matchesAge (locale-independent)', () {
    test('matches animals posted in EN, FR, and AR consistently', () {
      final enBaby = _animal('en_baby', '4 months');
      final frBaby = _animal('fr_baby', '5 mois');
      final arAdult = _animal('ar_adult', '٢ سنوات');
      final enSenior = _animal('en_senior', '9 years');

      const babyFilter = SearchFilters(ageGroup: 'Baby · under 6 months');
      expect(babyFilter.matches(enBaby), isTrue);
      expect(babyFilter.matches(frBaby), isTrue);
      expect(babyFilter.matches(arAdult), isFalse);
      expect(babyFilter.matches(enSenior), isFalse);

      const rangeFilter = SearchFilters(ageMin: 1, ageMax: 5);
      expect(rangeFilter.matches(enBaby), isFalse);
      expect(rangeFilter.matches(arAdult), isTrue);
      expect(rangeFilter.matches(enSenior), isFalse);
    });
  });
}
