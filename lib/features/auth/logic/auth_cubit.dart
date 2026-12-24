import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_controller.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/auth/data/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;

  AuthCubit({AuthRepository? repository})
      : _repository = repository ?? GetIt.I<AuthRepository>(),
        super(const AuthState());

  Future<void> restoreSession() async {
    emit(state.copyWith(status: AuthStatus.loading, message: ''));
    try {
      final user = await _repository.restoreSession();
      if (isClosed) return;
      if (user == null) {
        emit(const AuthState(
          status: AuthStatus.done,
          isSignedIn: false,
        ));
      } else {
        if (user.id.isNotEmpty) {
          await _startSync(user.id);
          if (isClosed) return;
        }
        emit(AuthState(
          status: AuthStatus.done,
          isSignedIn: true,
          userId: user.id,
          name: user.name,
          email: user.email,
          role: user.role,
          wilaya: user.wilaya,
        ));
      }
    } catch (_) {
      if (isClosed) return;
      emit(const AuthState(
        status: AuthStatus.error,
        isSignedIn: false,
        message: 'Something went wrong, try again',
      ));
    }
  }

  Future<ReturnResult> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
    required String wilaya,
    String? phone,
    String? orgName,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, message: ''));
    final result = await _repository.signUp(
      name: name,
      email: email,
      password: password,
      role: role,
      wilaya: wilaya,
      phone: phone,
      orgName: orgName,
    );

    if (!isClosed) {
      if (result.state) {
        final uid = _repository.currentUid;
        if (uid != null && uid.isNotEmpty) {
          await _startSync(uid);
          if (isClosed) return result;
        }
        emit(AuthState(
          status: AuthStatus.done,
          isSignedIn: true,
          userId: uid,
          name: name.trim(),
          email: email.trim(),
          role: role.trim().toLowerCase(),
          wilaya: wilaya.trim(),
          message: result.message,
        ));
      } else {
        emit(state.copyWith(
          status: AuthStatus.error,
          message: result.message,
        ));
      }
    }
    return result;
  }

  Future<ReturnResult> signIn({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, message: ''));
    final result = await _repository.signIn(
      email: email,
      password: password,
    );

    if (!isClosed) {
      if (result.state) {
        final uid = _repository.currentUid ?? '';
        if (uid.isNotEmpty) {
          await _startSync(uid);
          if (isClosed) return result;
        }
        final localUser = await _repository.loadLocalUser(uid);
        if (isClosed) return result;
        emit(AuthState(
          status: AuthStatus.done,
          isSignedIn: true,
          userId: uid.isEmpty ? null : uid,
          name: localUser?.name ?? '',
          email: localUser?.email ?? email.trim(),
          role: localUser?.role ?? 'adopter',
          wilaya: localUser?.wilaya ?? '',
          message: result.message,
        ));
      } else {
        emit(state.copyWith(
          status: AuthStatus.error,
          message: result.message,
        ));
      }
    }
    return result;
  }

  Future<ReturnResult> signOut() async {
    emit(state.copyWith(status: AuthStatus.loading, message: ''));
    try {
      await SyncController.instance.stop();
    } catch (e) {
      debugPrint('[sync] AuthCubit: stop failed during signOut: $e');
    }
    final result = await _repository.signOut();

    if (!isClosed) {
      if (result.state) {
        emit(AuthState(
          status: AuthStatus.done,
          isSignedIn: false,
          message: result.message,
        ));
      } else {
        emit(state.copyWith(
          status: AuthStatus.error,
          message: result.message,
        ));
      }
    }
    return result;
  }

  Future<void> _startSync(String uid) async {
    try {
      await SyncController.instance.start(uid);
    } catch (e) {
      debugPrint('[sync] AuthCubit: start failed for $uid: $e');
    }
  }
}
