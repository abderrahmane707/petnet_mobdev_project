import 'package:petnet_mobdev_project/features/animals/data/animals_repository.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';

enum AnimalsStatus { loading, done, error }

class AnimalsState {
  final AnimalsStatus status;
  final List<Animal> animals;
  final List<Animal> searchResults;
  final String searchQuery;
  final SearchFilters activeFilters;
  final AnimalSort activeSort;
  final bool isSearching;
  final String message;

  const AnimalsState({
    this.status = AnimalsStatus.loading,
    this.animals = const [],
    this.searchResults = const [],
    this.searchQuery = '',
    this.activeFilters = SearchFilters.empty,
    this.activeSort = AnimalSort.nearest,
    this.isSearching = false,
    this.message = '',
  });

  List<Animal> get urgent => animals.where((a) => a.isUrgent).toList();
  List<Animal> get nearby => animals.where((a) => !a.isUrgent).toList();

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
