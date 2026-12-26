import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/user_model.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';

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

  String? get currentUid => _auth.currentUser?.uid;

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
    final firebaseUser = _auth.currentUser;
    if (firebaseUser == null) return null;

    final uid = firebaseUser.uid;
    final localUser = await loadLocalUser(uid);
    try {
      await _profileRepository.setCurrent(uid);
    } catch (_) {}

    if (localUser != null) return localUser;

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

    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: trimmedEmail,
        password: password,
      );
      final uid = credential.user?.uid;
      if (uid == null || uid.isEmpty) {
        return const ReturnResult.fail('Something went wrong, try again');
      }

      await _firestore.collection('users').doc(uid).set({
        'name': trimmedName,
        'role': normalizedRole,
        'wilaya': trimmedWilaya,
        if (normalizedRole != 'adopter' &&
            trimmedPhone != null &&
            trimmedPhone.isNotEmpty)
          'contactPhone': trimmedPhone,
        if (trimmedOrgName != null && trimmedOrgName.isNotEmpty)
          'orgName': trimmedOrgName,
        'createdAt': FieldValue.serverTimestamp(),
      });
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('private')
          .doc('account')
          .set({
        'email': trimmedEmail,
        if (trimmedPhone != null && trimmedPhone.isNotEmpty)
          'phone': trimmedPhone,
      });

      final localUser = UserModel(
        id: uid,
        name: trimmedName,
        email: trimmedEmail,
        phone: trimmedPhone ?? '',
        wilaya: trimmedWilaya,
        role: normalizedRole,
        orgName: trimmedOrgName ?? '',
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
        final snapshot =
            await _firestore.collection('users').doc(uid).get();
        if (snapshot.exists) {
          remote = snapshot.data();
        }
        final private = await snapshot.reference
            .collection('private')
            .doc('account')
            .get();
        remote = {...?remote, ...?private.data()};
      } catch (_) {}

      final remoteRole = (remote?['role'] as String?)?.trim().toLowerCase();
      final localRole = localUser?.role.trim().toLowerCase();
      final resolvedRole = _validRoles.contains(remoteRole)
          ? remoteRole!
          : (_validRoles.contains(localRole) ? localRole! : 'adopter');

      final remoteName = (remote?['name'] as String?)?.trim();
      final resolvedName = _safeName(
        (remoteName != null && remoteName.isNotEmpty)
            ? remoteName
            : (localUser != null && localUser.name.trim().isNotEmpty
                ? localUser.name
                : credential.user?.displayName),
        trimmedEmail,
      );

      final remoteWilaya = (remote?['wilaya'] as String?)?.trim();
      final resolvedWilaya = (remoteWilaya != null && remoteWilaya.isNotEmpty)
          ? remoteWilaya
          : (localUser?.wilaya ?? '');

      final remoteEmail = (remote?['email'] as String?)?.trim();
      final resolvedEmail = (remoteEmail != null && remoteEmail.isNotEmpty)
          ? remoteEmail
          : ((localUser != null && localUser.email.trim().isNotEmpty)
              ? localUser.email
              : trimmedEmail);

      final remotePhone = (remote?['phone'] as String?)?.trim();
      final resolvedPhone = (remotePhone != null && remotePhone.isNotEmpty)
          ? remotePhone
          : (localUser?.phone ?? '');

      final remoteOrgName = (remote?['orgName'] as String?)?.trim();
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
      try {
        await _profileRepository.setCurrent('');
      } catch (_) {}
      return const ReturnResult.ok('Signed out');
    } catch (_) {
      return const ReturnResult.fail('Something went wrong, try again');
    }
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