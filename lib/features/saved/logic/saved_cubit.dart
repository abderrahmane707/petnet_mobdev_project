import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/saved/data/saved_repository.dart';
import 'saved_state.dart';

class SavedCubit extends Cubit<SavedState> {
  final SavedRepository _repository;

  SavedCubit({SavedRepository? repository})
      : _repository = repository ?? GetIt.I<SavedRepository>(),
        super(const SavedState());

  Future<void> load() async {
    emit(state.copyWith(status: SavedStatus.loading, message: ''));
    try {
      final savedIds = await _repository.ids();
      if (isClosed) return;
      emit(state.copyWith(
        status: SavedStatus.done,
        savedIds: savedIds,
        message: '',
      ));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(
        status: SavedStatus.error,
        message: 'Could not load saved animals.',
      ));
    }
  }

  Future<ReturnResult> toggle(String animalId) async {
    final result = await _repository.toggle(animalId);
    if (result.state) {
      try {
        final savedIds = await _repository.ids();
        if (!isClosed) {
          emit(state.copyWith(
            status: SavedStatus.done,
            savedIds: savedIds,
            message: '',
          ));
        }
      } catch (_) {
        final updated = Set<String>.of(state.savedIds);
        if (!updated.remove(animalId)) {
          updated.add(animalId);
        }
        if (!isClosed) {
          emit(state.copyWith(
            status: SavedStatus.done,
            savedIds: updated,
            message: '',
          ));
        }
      }
    }
    return result;
  }
}
