import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/auth/data/verification_policy.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/user_model.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';
import 'package:petnet_mobdev_project/features/settings/data/repositories/settings_repository.dart';

class AuthRepository {
  static const _validRoles = {'adopter', 'owner', 'shelter'};
  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  final ProfileRepository _profileRepository;

  AuthRepository({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
    ProfileRepository? profileRepository,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance,
        _profileRepository = profileRepository ??
            (GetIt.I.isRegistered<ProfileRepository>()
                ? GetIt.I<ProfileRepository>()
                : ProfileRepository());

  static const Duration _restoreTimeout = Duration(seconds: 3);

  String? get currentUid => _auth.currentUser?.uid;

  bool get currentNeedsVerification =>
      userNeedsEmailVerification(_auth.currentUser);

  /// Saves the device FCM token into users/{uid}/private/account.
  Future<void> syncFcmToken(String? token) async {
    final uid = _auth.currentUser?.uid;
    final clean = token?.trim() ?? '';
    if (uid == null || uid.isEmpty || clean.isEmpty) return;
    try {
      await _firestore
          .collection(CloudPaths.users)
          .doc(uid)
          .collection(CloudPaths.privateSub)
          .doc(CloudPaths.privateAccountDoc)
          .set(
        {
          CloudPaths.fcmToken: clean,
          CloudPaths.updatedAt: FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    } catch (_) {}
  }

  Future<UserModel?> loadLocalUser(String uid) async {
    if (uid.isEmpty) return null;
    try {
      final db = await DbHelper.instance.database;
      final rows = await db.query(
        'users',
        where: 'id = ?',
        whereArgs: [uid],
        limit: 1,
      );
      if (rows.isEmpty) return null;
      return UserModel.fromMap(rows.first);
    } catch (_) {
      return null;
    }
  }

  Future<UserModel?> restoreSession() async {
    try {
      final initialUser = _auth.currentUser;
      if (initialUser == null) return null;

      try {
        await initialUser.reload().timeout(_restoreTimeout);
      } catch (_) {
        // Offline or slow network must not break session restore.
      }

      final firebaseUser = _auth.currentUser;
      if (firebaseUser == null) return null;

      final uid = firebaseUser.uid;
      try {
        await _profileRepository.setCurrent(uid);
      } catch (_) {}

      final localUser = await loadLocalUser(uid);
      if (localUser != null) return localUser;

      Map<String, dynamic>? remote;
      try {
        final snapshot = await _firestore
            .collection(CloudPaths.users)
            .doc(uid)
            .get()
            .timeout(_restoreTimeout);
        if (snapshot.exists) {
          remote = snapshot.data();
        }
        final private = await snapshot.reference
            .collection(CloudPaths.privateSub)
            .doc(CloudPaths.privateAccountDoc)
            .get()
            .timeout(_restoreTimeout);
        remote = {...?remote, ...?private.data()};
      } catch (_) {
        // Offline or timeout: fall back to basic Firebase user fields.
      }

      if (remote != null) {
        final email = firebaseUser.email ?? '';
        final remoteRole =
            (remote[CloudPaths.role] as String?)?.trim().toLowerCase();
        final resolvedRole =
            _validRoles.contains(remoteRole) ? remoteRole! : 'adopter';
        final remoteName = (remote[CloudPaths.name] as String?)?.trim();
        final resolvedName = _safeName(
          (remoteName != null && remoteName.isNotEmpty)
              ? remoteName
              : firebaseUser.displayName,
          email,
        );
        final remoteEmail = (remote[CloudPaths.email] as String?)?.trim();
        final resolvedEmail = (remoteEmail != null && remoteEmail.isNotEmpty)
            ? remoteEmail
            : email;
        final userModel = UserModel(
          id: uid,
          name: resolvedName,
          email: resolvedEmail,
          phone: (remote[CloudPaths.phone] as String?)?.trim() ?? '',
          wilaya: (remote[CloudPaths.wilaya] as String?)?.trim() ?? '',
          role: resolvedRole,
          orgName: (remote[CloudPaths.orgName] as String?)?.trim() ?? '',
          about: (remote[CloudPaths.about] as String?)?.trim() ?? '',
        );
        try {
          await _profileRepository.create(userModel);
        } catch (_) {}
        return userModel;
      }

      final fallbackName = _safeName(
        firebaseUser.displayName,
        firebaseUser.email ?? '',
      );
      return UserModel(
        id: uid,
        name: fallbackName,
        email: firebaseUser.email ?? '',
        role: 'adopter',
      );
    } catch (_) {
      return null;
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
    Blob? avatar,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      return const ReturnResult.fail('Enter your full name');
    }
    if (trimmedName.length < 3) {
      return const ReturnResult.fail('Use at least 3 letters for your name');
    }

    final trimmedEmail = email.trim();
    if (trimmedEmail.isEmpty) {
      return const ReturnResult.fail('Enter your email');
    }
    if (!_emailRegex.hasMatch(trimmedEmail)) {
      return const ReturnResult.fail('Invalid email address');
    }

    if (password.isEmpty) {
      return const ReturnResult.fail('Enter a password');
    }
    if (password.length < 8) {
      return const ReturnResult.fail(
        'Password must be at least 8 characters',
      );
    }

    final normalizedRole = role.trim().toLowerCase();
    if (!_validRoles.contains(normalizedRole)) {
      return const ReturnResult.fail('Please choose a valid role');
    }

    final trimmedWilaya = wilaya.trim();
    if (trimmedWilaya.isEmpty) {
      return const ReturnResult.fail('Choose your wilaya');
    }

    final trimmedPhone = phone?.trim();
    final trimmedOrgName = orgName?.trim();
    final trimmedAbout = about?.trim();

    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: trimmedEmail,
        password: password,
      );
      final uid = credential.user?.uid;
      if (uid == null || uid.isEmpty) {
        return const ReturnResult.fail('Something went wrong, try again');
      }

      // Public document: never include email, phone, or verified.
      await _firestore.collection(CloudPaths.users).doc(uid).set({
        CloudPaths.name: trimmedName,
        CloudPaths.role: normalizedRole,
        CloudPaths.wilaya: trimmedWilaya,
        if (normalizedRole != 'adopter' &&
            trimmedPhone != null &&
            trimmedPhone.isNotEmpty)
          CloudPaths.contactPhone: trimmedPhone,
        if (trimmedOrgName != null && trimmedOrgName.isNotEmpty)
          CloudPaths.orgName: trimmedOrgName,
        if (normalizedRole == 'shelter' &&
            trimmedAbout != null &&
            trimmedAbout.isNotEmpty)
          CloudPaths.about: trimmedAbout,
        if (avatar != null) CloudPaths.avatar: avatar,
        CloudPaths.createdAt: FieldValue.serverTimestamp(),
      });
      // Private document: email, phone, createdAt.
      await _firestore
          .collection(CloudPaths.users)
          .doc(uid)
          .collection(CloudPaths.privateSub)
          .doc(CloudPaths.privateAccountDoc)
          .set({
        CloudPaths.email: trimmedEmail,
        if (trimmedPhone != null && trimmedPhone.isNotEmpty)
          CloudPaths.phone: trimmedPhone,
        CloudPaths.createdAt: FieldValue.serverTimestamp(),
      });

      final localUser = UserModel(
        id: uid,
        name: trimmedName,
        email: trimmedEmail,
        phone: trimmedPhone ?? '',
        wilaya: trimmedWilaya,
        role: normalizedRole,
        orgName: trimmedOrgName ?? '',
        about: trimmedAbout ?? '',
      );
      final localResult = await _profileRepository.create(localUser);
      if (!localResult.state) {
        return localResult;
      }

      return const ReturnResult.ok('Account created');
    } on FirebaseAuthException catch (e) {
      return ReturnResult.fail(_mapAuthError(e));
    } catch (_) {
      return const ReturnResult.fail('Something went wrong, try again');
    }
  }

  Future<ReturnResult> signIn({
    required String email,
    required String password,
  }) async {
    final trimmedEmail = email.trim();
    if (trimmedEmail.isEmpty) {
      return const ReturnResult.fail('Enter your email');
    }
    if (!_emailRegex.hasMatch(trimmedEmail)) {
      return const ReturnResult.fail('Invalid email address');
    }
    if (password.isEmpty) {
      return const ReturnResult.fail('Enter your password');
    }

    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: trimmedEmail,
        password: password,
      );
      final uid = credential.user?.uid;
      if (uid == null || uid.isEmpty) {
        return const ReturnResult.fail('Something went wrong, try again');
      }

      final localUser = await loadLocalUser(uid);

      Map<String, dynamic>? remote;
      try {
        final snapshot = await _firestore
            .collection(CloudPaths.users)
            .doc(uid)
            .get();
        if (snapshot.exists) {
          remote = snapshot.data();
        }
        final private = await snapshot.reference
            .collection(CloudPaths.privateSub)
            .doc(CloudPaths.privateAccountDoc)
            .get();
        remote = {...?remote, ...?private.data()};
      } catch (_) {}

      final remoteRole =
          (remote?[CloudPaths.role] as String?)?.trim().toLowerCase();
      final localRole = localUser?.role.trim().toLowerCase();
      final resolvedRole = _validRoles.contains(remoteRole)
          ? remoteRole!
          : (_validRoles.contains(localRole) ? localRole! : 'adopter');

      final remoteName = (remote?[CloudPaths.name] as String?)?.trim();
      final resolvedName = _safeName(
        (remoteName != null && remoteName.isNotEmpty)
            ? remoteName
            : (localUser != null && localUser.name.trim().isNotEmpty
                ? localUser.name
                : credential.user?.displayName),
        trimmedEmail,
      );

      final remoteWilaya = (remote?[CloudPaths.wilaya] as String?)?.trim();
      final resolvedWilaya = (remoteWilaya != null && remoteWilaya.isNotEmpty)
          ? remoteWilaya
          : (localUser?.wilaya ?? '');

      final remoteEmail = (remote?[CloudPaths.email] as String?)?.trim();
      final resolvedEmail = (remoteEmail != null && remoteEmail.isNotEmpty)
          ? remoteEmail
          : ((localUser != null && localUser.email.trim().isNotEmpty)
              ? localUser.email
              : trimmedEmail);

      final remotePhone = (remote?[CloudPaths.phone] as String?)?.trim();
      final resolvedPhone = (remotePhone != null && remotePhone.isNotEmpty)
          ? remotePhone
          : (localUser?.phone ?? '');

      final remoteOrgName = (remote?[CloudPaths.orgName] as String?)?.trim();
      final resolvedOrgName =
          (remoteOrgName != null && remoteOrgName.isNotEmpty)
              ? remoteOrgName
              : (localUser?.orgName ?? '');

      final userModel = UserModel(
        id: uid,
        name: resolvedName,
        email: resolvedEmail,
        phone: resolvedPhone,
        wilaya: resolvedWilaya,
        role: resolvedRole,
        orgName: resolvedOrgName,
        about: localUser?.about ?? '',
        avatar: localUser?.avatar ?? 'assets/images/profile.png',
      );

      final localResult = await _profileRepository.create(userModel);
      if (!localResult.state) {
        return localResult;
      }

      return const ReturnResult.ok('Signed in');
    } on FirebaseAuthException catch (e) {
      return ReturnResult.fail(_mapAuthError(e));
    } catch (_) {
      return const ReturnResult.fail('Something went wrong, try again');
    }
  }

  Future<ReturnResult> signOut() async {
    try {
      await _auth.signOut();
      await clearLocalCurrentUser();
      return const ReturnResult.ok('Signed out');
    } catch (_) {
      return const ReturnResult.fail('Something went wrong, try again');
    }
  }

  /// Clears the locally persisted `current_user_id` setting without throwing.
  Future<void> clearLocalCurrentUser() async {
    try {
      await _profileRepository.setCurrent('');
    } catch (_) {}
  }

  /// Sends Firebase's built-in email verification link in the app language.
  Future<ReturnResult> sendVerificationEmail({String? languageCode}) async {
    final user = _auth.currentUser;
    if (user == null) {
      return const ReturnResult.fail('Please sign in first');
    }

    try {
      final resolvedLanguage = await _resolveLanguageCode(languageCode);
      await _auth.setLanguageCode(resolvedLanguage);
      await user.sendEmailVerification();
      return const ReturnResult.ok('Verification email sent');
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'too-many-requests':
          return const ReturnResult.fail(
            'Too many requests. Please wait before resending.',
          );
        case 'network-request-failed':
          return const ReturnResult.fail('No internet connection');
        default:
          return const ReturnResult.fail('Could not send verification email');
      }
    } catch (_) {
      return const ReturnResult.fail('Could not send verification email');
    }
  }

  /// Reloads the Firebase user and returns the latest `emailVerified` flag.
  Future<bool> refreshVerification() async {
    final user = _auth.currentUser;
    if (user == null) return false;
    try {
      await user.reload().timeout(_restoreTimeout);
    } catch (_) {
      // Offline: return the cached flag without throwing.
    }
    return _auth.currentUser?.emailVerified ?? false;
  }

  /// Sends a password reset email in the app's active language (`en`/`fr`/`ar`).
  Future<ReturnResult> sendPasswordReset(
    String email, {
    String? languageCode,
  }) async {
    const genericOk =
        'If an account exists for this email, a reset link was sent.';
    final trimmedEmail = email.trim();
    if (trimmedEmail.isEmpty) {
      return const ReturnResult.fail('Enter your email');
    }
    if (!_emailRegex.hasMatch(trimmedEmail)) {
      return const ReturnResult.fail('Invalid email address');
    }

    try {
      final resolvedLanguage = await _resolveLanguageCode(languageCode);
      await _auth.setLanguageCode(resolvedLanguage);
      await _auth.sendPasswordResetEmail(email: trimmedEmail);
      return const ReturnResult.ok(genericOk);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return const ReturnResult.ok(genericOk);
      }
      if (e.code == 'invalid-email') {
        return const ReturnResult.fail('Invalid email address');
      }
      if (e.code == 'network-request-failed') {
        return const ReturnResult.fail('No internet connection');
      }
      return const ReturnResult.fail('Something went wrong, try again');
    } catch (_) {
      return const ReturnResult.fail('Something went wrong, try again');
    }
  }

  /// Reauthenticates the currently signed-in user with their [password].
  Future<ReturnResult> reauthenticate(String password) async {
    if (password.isEmpty) {
      return const ReturnResult.fail('Enter your password');
    }
    final user = _auth.currentUser;
    final email = user?.email?.trim() ?? '';
    if (user == null || email.isEmpty) {
      return const ReturnResult.fail('Please sign in first');
    }

    try {
      final credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      await user
          .reauthenticateWithCredential(credential)
          .timeout(const Duration(seconds: 15));
      return const ReturnResult.ok('');
    } on FirebaseAuthException catch (e) {
      return ReturnResult.fail(_mapDeleteOrReauthError(e));
    } on SocketException {
      return const ReturnResult.fail(
        'No internet connection. Please try again when online.',
      );
    } on TimeoutException {
      return const ReturnResult.fail(
        'No internet connection. Please try again when online.',
      );
    } catch (_) {
      return const ReturnResult.fail('Something went wrong, try again');
    }
  }

  /// Deletes the currently signed-in Firebase Auth account and clears the
  /// local current user pointer.
  Future<ReturnResult> deleteAuthUser() async {
    final user = _auth.currentUser;
    if (user == null) {
      return const ReturnResult.fail('Please sign in first');
    }

    try {
      await user.delete().timeout(const Duration(seconds: 15));
      await clearLocalCurrentUser();
      return const ReturnResult.ok('Account deleted');
    } on FirebaseAuthException catch (e) {
      return ReturnResult.fail(_mapDeleteOrReauthError(e));
    } on SocketException {
      return const ReturnResult.fail(
        'No internet connection. Please try again when online.',
      );
    } on TimeoutException {
      return const ReturnResult.fail(
        'No internet connection. Please try again when online.',
      );
    } catch (_) {
      return const ReturnResult.fail('Could not delete your account');
    }
  }

  String _mapDeleteOrReauthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'wrong-password':
      case 'invalid-credential':
        return 'Wrong password';
      case 'network-request-failed':
        return 'No internet connection. Please try again when online.';
      case 'requires-recent-login':
        return 'Please sign in again to delete your account';
      case 'too-many-requests':
        return 'Too many attempts, try again later';
      case 'user-mismatch':
      case 'user-not-found':
      case 'user-disabled':
        return 'Please sign in again to delete your account';
      default:
        return 'Could not delete your account';
    }
  }

  Future<String> _resolveLanguageCode(String? override) async {
    final candidate = override?.trim().toLowerCase();
    if (candidate != null && SettingsRepository.languages.contains(candidate)) {
      return candidate;
    }
    try {
      final settingsRepo = GetIt.I.isRegistered<SettingsRepository>()
          ? GetIt.I<SettingsRepository>()
          : SettingsRepository();
      final all = await settingsRepo.loadAll();
      final stored = all['language']?.trim().toLowerCase();
      if (stored != null && SettingsRepository.languages.contains(stored)) {
        return stored;
      }
    } catch (_) {}
    return 'en';
  }

  String _safeName(String? candidate, String email) {
    final trimmed = (candidate ?? '').trim();
    if (trimmed.length >= 3) return trimmed;
    final prefix = email.split('@').first.trim();
    if (prefix.length >= 3) return prefix;
    return 'PetNet User';
  }

  String _mapAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return 'Wrong email or password';
      case 'email-already-in-use':
        return 'This email is already registered';
      case 'weak-password':
        return 'Password is too weak';
      case 'invalid-email':
        return 'Invalid email address';
      case 'network-request-failed':
        return 'No internet connection';
      default:
        return 'Something went wrong, try again';
    }
  }
}
