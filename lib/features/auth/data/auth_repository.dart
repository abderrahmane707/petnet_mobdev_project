import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/user_model.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';

class AuthRepository {
  static const _validRoles = {'adopter', 'owner', 'shelter'};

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
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmedEmail)) {
      return const ReturnResult.fail('Enter a valid email');
    }

    if (password.length < 6) {
      return const ReturnResult.fail(
        'Password must be at least 6 characters',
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
        return const ReturnResult.fail('Could not create account.');
      }

      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'name': trimmedName,
        'email': trimmedEmail,
        'role': normalizedRole,
        'wilaya': trimmedWilaya,
        if (trimmedPhone != null && trimmedPhone.isNotEmpty)
          'phone': trimmedPhone,
        if (trimmedOrgName != null && trimmedOrgName.isNotEmpty)
          'orgName': trimmedOrgName,
        'createdAt': FieldValue.serverTimestamp(),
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
    } on FirebaseException catch (e) {
      return ReturnResult.fail(
        e.message ?? 'Could not save user profile (${e.code}).',
      );
    } catch (_) {
      return const ReturnResult.fail(
        'Could not create account. Please try again.',
      );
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
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmedEmail)) {
      return const ReturnResult.fail('Enter a valid email');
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
        return const ReturnResult.fail('Could not sign in.');
      }
      await _profileRepository.setCurrent(uid);
      return const ReturnResult.ok('Signed in');
    } on FirebaseAuthException catch (e) {
      return ReturnResult.fail(_mapAuthError(e));
    } catch (_) {
      return const ReturnResult.fail('Could not sign in. Please try again.');
    }
  }

  Future<ReturnResult> signOut() async {
    try {
      await _auth.signOut();
      return const ReturnResult.ok('Signed out');
    } catch (_) {
      return const ReturnResult.fail('Could not sign out.');
    }
  }

  String _mapAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'invalid-email':
        return 'Enter a valid email address.';
      case 'network-request-failed':
        return 'Network error. Check your connection and try again.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Invalid email or password.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'operation-not-allowed':
        return 'Email/password sign up is not enabled.';
      default:
        return e.message ?? 'Authentication failed (${e.code}).';
    }
  }
}
