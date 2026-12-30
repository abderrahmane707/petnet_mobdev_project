import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/features/organizations/data/directory_repository.dart';
import 'package:petnet_mobdev_project/features/organizations/data/directory_sync.dart';
import 'directory_state.dart';

class DirectoryCubit extends Cubit<DirectoryState> {
  static const Duration _syncDebounce = Duration(milliseconds: 300);

  final DirectoryRepository _repository;
  StreamSubscription<void>? _syncSub;
  Timer? _debounceTimer;

  DirectoryCubit({DirectoryRepository? repository})
      : _repository = repository ??
            (GetIt.I.isRegistered<DirectoryRepository>()
                ? GetIt.I<DirectoryRepository>()
                : DirectoryRepository()),
        super(const DirectoryState()) {
    _syncSub = DirectorySync.instance.changes.listen((_) {
      _debounceTimer?.cancel();
      _debounceTimer = Timer(_syncDebounce, () {
        if (!isClosed) {
          _reloadQuietly();
        }
      });
    });
  }

  Future<void> load() async {
    emit(state.copyWith(status: DirectoryStatus.loading, message: ''));
    try {
      final orgs = await _repository.all();
      if (isClosed) return;
      emit(state.copyWith(
        status: DirectoryStatus.done,
        organizations: orgs,
        message: '',
      ));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(
        status: DirectoryStatus.error,
        message: 'Could not load directory.',
      ));
    }
  }

  Future<void> _reloadQuietly() async {
    try {
      final orgs = await _repository.all();
      if (isClosed) return;
      emit(state.copyWith(
        status: DirectoryStatus.done,
        organizations: orgs,
        message: '',
      ));
    } catch (_) {
      // Keep cached directory rows visible if background reload fails.
    }
  }

  @override
  Future<void> close() async {
    _debounceTimer?.cancel();
    await _syncSub?.cancel();
    return super.close();
  }
}
