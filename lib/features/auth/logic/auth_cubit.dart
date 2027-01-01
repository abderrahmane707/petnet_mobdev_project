import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_controller.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/auth/data/auth_repository.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/account_data_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;
  final Future<void> Function(String uid) _onStartSync;
  final Future<void> Function({bool clear}) _onStopSync;

  AuthCubit({
    AuthRepository? repository,
    Future<void> Function(String uid)? onStartSync,
    Future<void> Function({bool clear})? onStopSync,
  })  : _repository = repository ?? GetIt.I<AuthRepository>(),
        _onStartSync = onStartSync ?? SyncController.instance.start,
        _onStopSync = onStopSync ?? SyncController.instance.stop,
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
          needsVerification: false,
        ));
      } else {
        final needsVerification = _repository.currentNeedsVerification;
        if (!needsVerification && user.id.isNotEmpty) {
          await _startSync(user.id);
          if (isClosed) return;
        }
        emit(AuthState(
          status: AuthStatus.done,
          isSignedIn: true,
          needsVerification: needsVerification,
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
        status: AuthStatus.done,
        isSignedIn: false,
        needsVerification: false,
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
    String? about,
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
      about: about,
    );

    if (!isClosed) {
      if (result.state) {
        final uid = _repository.currentUid;
        final needsVerification = _repository.currentNeedsVerification;
        if (needsVerification) {
          try {
            final mailResult = await _repository.sendVerificationEmail();
            if (!mailResult.state) {
              debugPrint(
                '[auth] verification email after signUp failed: '
                '${mailResult.message}',
              );
            }
          } catch (e) {
            debugPrint('[auth] verification email after signUp error: $e');
          }
        } else if (uid != null && uid.isNotEmpty) {
          await _startSync(uid);
          if (isClosed) return result;
        }
        emit(AuthState(
          status: AuthStatus.done,
          isSignedIn: true,
          needsVerification: needsVerification,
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
        final needsVerification = _repository.currentNeedsVerification;
        if (!needsVerification && uid.isNotEmpty) {
          await _startSync(uid);
          if (isClosed) return result;
        }
        final localUser = await _repository.loadLocalUser(uid);
        if (isClosed) return result;
        emit(AuthState(
          status: AuthStatus.done,
          isSignedIn: true,
          needsVerification: needsVerification,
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
      await _onStopSync(clear: true);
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

  /// Reloads the Firebase user; when verified, clears [AuthState.needsVerification]
  /// and starts sync.
  Future<bool> checkVerified() async {
    final verified = await _repository.refreshVerification();
    if (verified) {
      final uid = _repository.currentUid ?? state.userId ?? '';
      if (uid.isNotEmpty) {
        await _startSync(uid);
      }
      if (!isClosed) {
        emit(state.copyWith(
          status: AuthStatus.done,
          isSignedIn: true,
          needsVerification: false,
        ));
      }
    }
    return verified;
  }

  /// Resends the Firebase email verification link in the active app language.
  Future<ReturnResult> resendVerification({String? languageCode}) {
    return _repository.sendVerificationEmail(languageCode: languageCode);
  }

  Future<ReturnResult> sendPasswordReset(
    String email, {
    String? languageCode,
  }) {
    return _repository.sendPasswordReset(email, languageCode: languageCode);
  }

  /// Reauthenticates, stops sync, deletes cloud/local user data, deletes the
  /// Firebase Auth user, clears the local current user pointer, and resets
  /// [AuthState] to signed out.
  Future<ReturnResult> deleteAccount(String password) async {
    if (password.isEmpty) {
      return const ReturnResult.fail('Enter your password', code: 'password');
    }

    final uid = _repository.currentUid;
    final reauth = await _repository.reauthenticate(password);
    if (!reauth.state) {
      return reauth;
    }

    try {
      // Stop listeners without wiping local personal tables yet so a failed
      // cloud deletion leaves the current session intact.
      await _onStopSync(clear: false);
    } catch (e) {
      debugPrint('[sync] AuthCubit: stop failed during deleteAccount: $e');
    }

    final dataResult = await AccountDataService().deleteMyData();
    if (!dataResult.state) {
      if (uid != null && uid.isNotEmpty) {
        await _startSync(uid);
      }
      final lower = dataResult.message.toLowerCase();
      final isOffline = lower.contains('unavailable') ||
          lower.contains('network') ||
          lower.contains('timeout') ||
          lower.contains('socketexception');
      return ReturnResult.fail(
        isOffline
            ? 'No internet connection. Please try again when online.'
            : dataResult.message,
        code: isOffline ? 'offline' : dataResult.code,
      );
    }

    final deleteResult = await _repository.deleteAuthUser();
    if (!deleteResult.state) {
      return deleteResult;
    }

    await _repository.clearLocalCurrentUser();
    if (!isClosed) {
      emit(const AuthState(
        status: AuthStatus.done,
        isSignedIn: false,
        message: 'Account deleted',
      ));
    }
    return const ReturnResult.ok('Account deleted');
  }

  Future<void> _startSync(String uid) async {
    try {
      await _onStartSync(uid);
    } catch (e) {
      debugPrint('[sync] AuthCubit: start failed for $uid: $e');
    }
  }
}
