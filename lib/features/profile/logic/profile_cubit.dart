import 'dart:async';

import 'package:petnet_mobdev_project/core/services/sync/profile_sync.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';

import '../data/models/user_model.dart';
import '../data/repositories/profile_repository.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  late final ProfileRepository _repo;

  ProfileCubit() : super(const ProfileState.loading()) {
    _repo = GetIt.I.isRegistered<ProfileRepository>()
        ? GetIt.I<ProfileRepository>()
        : ProfileRepository();
    _sync = ProfileSync.instance.changes.listen((_) => load());
    load();
  }

  StreamSubscription<void>? _sync;

  @override
  Future<void> close() {
    _sync?.cancel();
    return super.close();
  }

  Future<void> load() async {
    emit(ProfileState(status: ProfileStatus.loading, user: state.user));
    try {
      final user = await _repo.current();
      if (isClosed) return;
      if (user == null) {
        emit(const ProfileState(
          status: ProfileStatus.error,
          message: 'No user found',
        ));
      } else {
        emit(ProfileState(status: ProfileStatus.done, user: user));
      }
    } catch (e) {
      if (isClosed) return;
      emit(ProfileState(
        status: ProfileStatus.error,
        user: state.user,
        message: e.toString(),
      ));
    }
  }

  Future<ReturnResult> save(UserModel user) async {
    final result = await _repo.save(user);
    if (result.state) await load();
    return result;
  }

  Future<ReturnResult> create(UserModel user) async {
    final result = await _repo.create(user);
    if (result.state) await load();
    return result;
  }
}