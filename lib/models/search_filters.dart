import '../models/animal.dart';

class ActiveFilterChip {
  final String key;
  final String label;

  const ActiveFilterChip(this.key, this.label);
}

class SearchFilters {
  final String query;
  final String species;
  final String sex;
  final String? ageGroup; // visual only
  final double ageMin; // visual only
  final double ageMax; // visual only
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
      default:
        return this;
    }
  }

  /// Only species, sex and search query filter; age and size are visual only.
  bool matches(Animal animal) {
    if (species == 'Rabbits') {
      if (animal.species != 'Rabbit') return false;
    } else if (species != 'All') {
      if (!animal.matchesChip(species)) return false;
    }

    if (sex != 'Any' && animal.sex.toLowerCase() != sex.toLowerCase()) {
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
