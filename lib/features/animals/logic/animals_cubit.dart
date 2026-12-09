import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_repository.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'animals_state.dart';

class AnimalsCubit extends Cubit<AnimalsState> {
  final AnimalsRepository _repository;

  AnimalsCubit({AnimalsRepository? repository})
      : _repository = repository ?? GetIt.I<AnimalsRepository>(),
        super(const AnimalsState());

  Future<void> load() async {
    emit(state.copyWith(status: AnimalsStatus.loading, message: ''));
    try {
      final animals = await _repository.getAll(sort: AnimalSort.nearest);
      emit(state.copyWith(
        status: AnimalsStatus.done,
        animals: animals,
        message: '',
      ));
    } catch (_) {
      emit(state.copyWith(
        status: AnimalsStatus.error,
        message: 'Could not load animals.',
      ));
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
