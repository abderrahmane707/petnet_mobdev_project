import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/animals/data/animal_photos_repository.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_repository.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_sync.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';
import 'animals_state.dart';

class AnimalsCubit extends Cubit<AnimalsState> {
  static const Duration _syncDebounce = Duration(milliseconds: 400);

  final AnimalsRepository _repository;
  final AnimalPhotosRepository _photosRepository;
  StreamSubscription<void>? _syncSub;
  Timer? _debounceTimer;
  int _searchToken = 0;

  AnimalsCubit({
    AnimalsRepository? repository,
    AnimalPhotosRepository? photosRepository,
  })  : _repository = repository ?? GetIt.I<AnimalsRepository>(),
        _photosRepository = photosRepository ??
            (GetIt.I.isRegistered<AnimalPhotosRepository>()
                ? GetIt.I<AnimalPhotosRepository>()
                : AnimalPhotosRepository()),
        super(const AnimalsState()) {
    _syncSub = AnimalsSync.instance.changes.listen((_) {
      _debounceTimer?.cancel();
      _debounceTimer = Timer(_syncDebounce, () {
        if (!isClosed) {
          reloadQuietly();
        }
      });
    });
  }

  Future<void> load() async {
    emit(state.copyWith(status: AnimalsStatus.loading, message: ''));
    try {
      await _fetchAndEmit();
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(
        status: AnimalsStatus.error,
        message: 'Could not load animals.',
      ));
    }
  }

  /// Reloads all animals and re-runs the active search without emitting
  /// [AnimalsStatus.loading] (used when live sync updates SQLite).
  Future<void> reloadQuietly() async {
    try {
      await _fetchAndEmit();
    } catch (_) {
      // Keep the currently visible cached data if a background refresh fails.
    }
  }

  Future<void> _fetchAndEmit() async {
    final animals = await _repository.getAll(sort: AnimalSort.nearest);
    if (isClosed) return;

    final hasCustomSearch = state.searchQuery.isNotEmpty ||
        state.activeFilters.query.isNotEmpty ||
        state.activeFilters.activeCount > 0 ||
        state.activeSort != AnimalSort.nearest;

    final searchResults = hasCustomSearch
        ? await _repository.search(
            query: state.searchQuery,
            filters: state.activeFilters,
            sort: state.activeSort,
          )
        : animals;
    if (isClosed) return;

    emit(state.copyWith(
      status: AnimalsStatus.done,
      animals: animals,
      searchResults: searchResults,
      message: '',
    ));
  }

  /// Loads cached/downloaded full photos for [animal]. Screens call this
  /// instead of calling [AnimalPhotosRepository] directly.
  Future<AnimalPhotos> loadPhotos(Animal animal) {
    return _photosRepository.load(animal);
  }

  @override
  Future<void> close() async {
    _debounceTimer?.cancel();
    await _syncSub?.cancel();
    return super.close();
  }

  Future<void> searchAnimals({
    String? query,
    SearchFilters? filters,
    AnimalSort? sort,
  }) async {
    final token = ++_searchToken;

    final String nextQuery;
    final SearchFilters nextFilters;
    if (query != null && filters != null) {
      nextQuery = query;
      nextFilters = filters.copyWith(query: query);
    } else if (query != null) {
      nextQuery = query;
      nextFilters = state.activeFilters.copyWith(query: query);
    } else if (filters != null) {
      nextFilters = filters;
      nextQuery = filters.query;
    } else {
      nextQuery = state.searchQuery;
      nextFilters = state.activeFilters;
    }
    final nextSort = sort ?? state.activeSort;

    emit(state.copyWith(
      searchQuery: nextQuery,
      activeFilters: nextFilters,
      activeSort: nextSort,
      isSearching: true,
      message: '',
    ));

    try {
      final results = await _repository.search(
        query: nextQuery,
        filters: nextFilters,
        sort: nextSort,
      );
      if (isClosed || token != _searchToken) return;
      emit(state.copyWith(
        searchResults: results,
        isSearching: false,
        message: '',
      ));
    } catch (_) {
      if (isClosed || token != _searchToken) return;
      emit(state.copyWith(
        isSearching: false,
        message: 'Could not search animals.',
      ));
    }
  }

  void resetSearch() {
    _searchToken++;
    emit(state.copyWith(
      searchQuery: '',
      activeFilters: SearchFilters.empty,
      activeSort: AnimalSort.nearest,
      searchResults: state.animals,
      isSearching: false,
      message: '',
    ));
  }

  Future<Animal?> getAnimalById(String id) async {
    for (final animal in state.animals) {
      if (animal.id == id) return animal;
    }
    try {
      return await _repository.getById(id);
    } catch (_) {
      return null;
    }
  }

  Future<ReturnResult> addAnimal(Animal animal) async {
    final result = await _repository.insert(animal);
    if (result.state) {
      await load();
    }
    return result;
  }

  Future<ReturnResult> deleteAnimal(String id) async {
    final result = await _repository.delete(id);
    if (result.state) {
      await load();
    }
    return result;
  }
}
