import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/auth/data/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;

  AuthCubit({AuthRepository? repository})
      : _repository = repository ?? GetIt.I<AuthRepository>(),
        super(const AuthState());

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
        emit(AuthState(
          status: AuthStatus.authenticated,
          uid: _repository.currentUid,
          role: role.trim().toLowerCase(),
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
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          uid: _repository.currentUid,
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
    final result = await _repository.signOut();

    if (!isClosed) {
      if (result.state) {
        emit(AuthState(
          status: AuthStatus.unauthenticated,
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
}
