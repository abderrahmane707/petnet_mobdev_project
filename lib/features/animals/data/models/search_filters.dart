import 'package:petnet_mobdev_project/core/utils/age_utils.dart';

import 'animal.dart';

class ActiveFilterChip {
  final String key;
  final String label;

  const ActiveFilterChip(this.key, this.label);
}

class SearchFilters {
  final String query;
  final String species;
  final String sex;
  final String? ageGroup;
  final double ageMin;
  final double ageMax;
  final String size; // visual only

  const SearchFilters({
    this.query = '',
    this.species = 'All',
    this.sex = 'Any',
    this.ageGroup,
    this.ageMin = 0,
    this.ageMax = 15,
    this.size = 'Any',
  });

  static const empty = SearchFilters();

  bool get hasAgeRangeFilter => ageMin > 0 || ageMax < 15;

  bool get hasAgeFilter => ageGroup != null || hasAgeRangeFilter;

  SearchFilters copyWith({
    String? query,
    String? species,
    String? sex,
    String? ageGroup,
    bool clearAgeGroup = false,
    double? ageMin,
    double? ageMax,
    String? size,
  }) {
    return SearchFilters(
      query: query ?? this.query,
      species: species ?? this.species,
      sex: sex ?? this.sex,
      ageGroup: clearAgeGroup ? null : (ageGroup ?? this.ageGroup),
      ageMin: ageMin ?? this.ageMin,
      ageMax: ageMax ?? this.ageMax,
      size: size ?? this.size,
    );
  }

  SearchFilters resetKeepingQuery() => SearchFilters(query: query);

  List<ActiveFilterChip> get activeChips => [
        if (species != 'All') ActiveFilterChip('species', species),
        if (size != 'Any') ActiveFilterChip('size', size),
        if (sex != 'Any') ActiveFilterChip('sex', sex),
        if (ageGroup != null) ActiveFilterChip('ageGroup', ageGroup!),
        if (hasAgeRangeFilter)
          ActiveFilterChip('ageRange', '${ageMin.round()}-${ageMax.round()}'),
      ];

  int get activeCount => activeChips.length;

  SearchFilters removeChip(String key) {
    switch (key) {
      case 'species':
        return copyWith(species: 'All');
      case 'size':
        return copyWith(size: 'Any');
      case 'sex':
        return copyWith(sex: 'Any');
      case 'ageGroup':
        return copyWith(clearAgeGroup: true);
      case 'ageRange':
        return copyWith(ageMin: 0, ageMax: 15);
      default:
        return this;
    }
  }

  /// Locale-independent age match using canonical/legacy parsing via
  /// [ageInYears]. Matches animals posted in English, French, or Arabic.
  bool matchesAge(Animal animal) {
    if (!hasAgeFilter) return true;
    final years = ageInYears(animal.ageLabel);
    if (years == null) return false;

    if (ageGroup != null) {
      final matchesGroup = switch (ageGroup) {
        'Baby · under 6 months' => years < 0.5,
        'Young' => years >= 0.5 && years < 2.0,
        'Adult' => years >= 2.0 && years < 7.0,
        'Senior' => years >= 7.0,
        _ => true,
      };
      if (!matchesGroup) return false;
    }

    if (hasAgeRangeFilter) {
      if (years < ageMin) return false;
      if (ageMax < 15 && years > ageMax) return false;
    }

    return true;
  }

  /// Filters by species, sex, age (locale-independent), and search query.
  bool matches(Animal animal) {
    if (species == 'Rabbits') {
      if (animal.species != 'Rabbit') return false;
    } else if (species != 'All') {
      if (!animal.matchesChip(species)) return false;
    }

    if (sex != 'Any' && animal.sex.toLowerCase() != sex.toLowerCase()) {
      return false;
    }

    if (!matchesAge(animal)) {
      return false;
    }

    final q = query.trim().toLowerCase();
    if (q.isNotEmpty) {
      final haystack =
          '${animal.name} ${animal.species} ${animal.breed} ${animal.shelterName} ${animal.location} ${animal.condition ?? ''}'
              .toLowerCase();
      if (!haystack.contains(q)) return false;
    }

    return true;
  }

  List<Animal> apply(List<Animal> animals) => animals.where(matches).toList();
}
