// Protects AuthCubit state transitions using a hand-written fake
// AuthRepository registered in GetIt and injected no-op sync callbacks.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/auth/data/auth_repository.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_state.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/user_model.dart';

class _FakeAuthRepository implements AuthRepository {
  String? uid;
  bool needsVerification = false;
  UserModel? sessionUser;
  UserModel? localUser;
  ReturnResult signInResult = const ReturnResult.ok('Signed in');
  ReturnResult signUpResult = const ReturnResult.ok('Account created');
  ReturnResult signOutResult = const ReturnResult.ok('Signed out');
  bool verificationEmailSent = false;

  @override
  String? get currentUid => uid;

  @override
  bool get currentNeedsVerification => needsVerification;

  @override
  Future<UserModel?> restoreSession() async => sessionUser;

  @override
  Future<UserModel?> loadLocalUser(String uid) async => localUser;

  @override
  Future<ReturnResult> signIn({
    required String email,
    required String password,
  }) async =>
      signInResult;

  @override
  Future<ReturnResult> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
    required String wilaya,
    String? phone,
    String? orgName,
    String? about,
    Blob? avatar,
  }) async =>
      signUpResult;

  @override
  Future<ReturnResult> signOut() async {
    if (signOutResult.state) {
      uid = null;
      sessionUser = null;
      localUser = null;
    }
    return signOutResult;
  }

  @override
  Future<ReturnResult> sendVerificationEmail({String? languageCode}) async {
    verificationEmailSent = true;
    return const ReturnResult.ok('Verification email sent');
  }

  @override
  Future<void> clearLocalCurrentUser() async {}

  @override
  Future<ReturnResult> deleteAuthUser() async =>
      const ReturnResult.ok('Account deleted');

  @override
  Future<ReturnResult> reauthenticate(String password) async =>
      const ReturnResult.ok('');

  @override
  Future<bool> refreshVerification() async => !needsVerification;

  @override
  Future<ReturnResult> sendPasswordReset(
    String email, {
    String? languageCode,
  }) async =>
      const ReturnResult.ok('');

  @override
  Future<void> syncFcmToken(String? token) async {}
}

void main() {
  late _FakeAuthRepository fakeRepo;
  late List<String> startedSyncUids;
  late int stoppedSyncCalls;

  setUp(() async {
    await GetIt.I.reset();
    fakeRepo = _FakeAuthRepository();
    startedSyncUids = [];
    stoppedSyncCalls = 0;
    GetIt.I.registerSingleton<AuthRepository>(fakeRepo);
  });

  tearDown(() async {
    await GetIt.I.reset();
  });

  AuthCubit buildCubit() => AuthCubit(
        onStartSync: (uid) async => startedSyncUids.add(uid),
        onStopSync: ({bool clear = true}) async => stoppedSyncCalls++,
      );

  test('initial state is loading and signed out', () {
    final cubit = buildCubit();
    addTearDown(cubit.close);

    expect(cubit.state.status, AuthStatus.loading);
    expect(cubit.state.isSignedIn, isFalse);
    expect(cubit.state.needsVerification, isFalse);
  });

  test('restoreSession emits done and signed out when no session exists',
      () async {
    fakeRepo.sessionUser = null;
    final cubit = buildCubit();
    addTearDown(cubit.close);

    await cubit.restoreSession();

    expect(cubit.state.status, AuthStatus.done);
    expect(cubit.state.isSignedIn, isFalse);
    expect(startedSyncUids, isEmpty);
  });

  test('signIn success loads local user, starts sync, and emits done',
      () async {
    fakeRepo.uid = 'u_1';
    fakeRepo.needsVerification = false;
    fakeRepo.localUser = const UserModel(
      id: 'u_1',
      name: 'Amina',
      email: 'amina@petnet.dz',
      role: 'owner',
      wilaya: 'Oran',
    );
    final cubit = buildCubit();
    addTearDown(cubit.close);

    final result = await cubit.signIn(
      email: 'amina@petnet.dz',
      password: 'password123',
    );

    expect(result.state, isTrue);
    expect(cubit.state.status, AuthStatus.done);
    expect(cubit.state.isSignedIn, isTrue);
    expect(cubit.state.userId, 'u_1');
    expect(cubit.state.name, 'Amina');
    expect(cubit.state.role, 'owner');
    expect(cubit.state.wilaya, 'Oran');
    expect(startedSyncUids, ['u_1']);
  });

  test('signIn failure emits error and does not start sync', () async {
    fakeRepo.signInResult = const ReturnResult.fail(
      'Wrong email or password',
      code: 'wrong_credentials',
    );
    final cubit = buildCubit();
    addTearDown(cubit.close);

    final result = await cubit.signIn(
      email: 'amina@petnet.dz',
      password: 'bad',
    );

    expect(result.state, isFalse);
    expect(result.code, 'wrong_credentials');
    expect(cubit.state.status, AuthStatus.error);
    expect(cubit.state.isSignedIn, isFalse);
    expect(cubit.state.message, 'Wrong email or password');
    expect(startedSyncUids, isEmpty);
  });

  test('signUp needing verification sends email and skips starting sync',
      () async {
    fakeRepo.uid = 'u_new';
    fakeRepo.needsVerification = true;
    final cubit = buildCubit();
    addTearDown(cubit.close);

    final result = await cubit.signUp(
      name: 'Yasmine',
      email: 'yasmine@gmail.com',
      password: 'password123',
      role: 'adopter',
      wilaya: 'Alger',
    );

    expect(result.state, isTrue);
    expect(cubit.state.status, AuthStatus.done);
    expect(cubit.state.isSignedIn, isTrue);
    expect(cubit.state.needsVerification, isTrue);
    expect(cubit.state.userId, 'u_new');
    expect(fakeRepo.verificationEmailSent, isTrue);
    expect(startedSyncUids, isEmpty);
  });

  test('signOut stops sync and resets state to signed out', () async {
    fakeRepo.uid = 'u_1';
    final cubit = buildCubit();
    addTearDown(cubit.close);

    final result = await cubit.signOut();

    expect(result.state, isTrue);
    expect(stoppedSyncCalls, 1);
    expect(cubit.state.status, AuthStatus.done);
    expect(cubit.state.isSignedIn, isFalse);
    expect(cubit.state.userId, isNull);
  });
}
