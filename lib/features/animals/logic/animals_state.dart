import 'package:petnet_mobdev_project/features/animals/data/animals_repository.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';

enum AnimalsStatus { loading, done, error }

class AnimalsState {
  final AnimalsStatus status;
  final List<Animal> animals;
  final List<Animal> _searchResults;
  final String searchQuery;
  final SearchFilters activeFilters;
  final AnimalSort activeSort;
  final bool isSearching;
  final String message;

  const AnimalsState({
    this.status = AnimalsStatus.loading,
    this.animals = const [],
    List<Animal> searchResults = const [],
    this.searchQuery = '',
    this.activeFilters = SearchFilters.empty,
    this.activeSort = AnimalSort.nearest,
    this.isSearching = false,
    this.message = '',
  }) : _searchResults = searchResults;

  /// What people browse and save: adopted animals are hidden. [animals] keeps
  /// them for the owner's own list and pictures.
  List<Animal> get listed => _visible(animals);
  List<Animal> get searchResults => _visible(_searchResults);
  List<Animal> get urgent => listed.where((a) => a.isUrgent).toList();
  List<Animal> get nearby => listed.where((a) => !a.isUrgent).toList();

  static List<Animal> _visible(List<Animal> list) =>
      list.where((a) => a.status != AnimalStatus.adopted).toList();

  AnimalsState copyWith({
    AnimalsStatus? status,
    List<Animal>? animals,
    List<Animal>? searchResults,
    String? searchQuery,
    SearchFilters? activeFilters,
    AnimalSort? activeSort,
    bool? isSearching,
    String? message,
  }) {
    return AnimalsState(
      status: status ?? this.status,
      animals: animals ?? this.animals,
      searchResults: searchResults ?? this.searchResults,
      searchQuery: searchQuery ?? this.searchQuery,
      activeFilters: activeFilters ?? this.activeFilters,
      activeSort: activeSort ?? this.activeSort,
      isSearching: isSearching ?? this.isSearching,
      message: message ?? this.message,
    );
  }
}