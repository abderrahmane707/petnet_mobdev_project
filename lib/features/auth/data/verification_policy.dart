import 'package:firebase_auth/firebase_auth.dart';

/// Email domains exempt from verification (for example seeded demo accounts).
const List<String> kVerificationExemptDomains = ['petnet.dz'];

/// Accounts created before this UTC timestamp (old test accounts with fake
/// emails) are exempt from email verification. Adjust this cutoff as needed.
///
/// Declared `final` rather than `const` because `DateTime.utc` is not a const
/// constructor in Dart.
final DateTime kEmailVerificationRequiredFrom =
    DateTime.utc(2026, 12, 28, 21, 0);

/// Pure policy function returning `true` when an account must verify its email
/// address before entering the main app.
///
/// Returns `false` when:
/// - [emailVerified] is already `true`.
/// - [email]'s domain is listed in [kVerificationExemptDomains].
/// - [createdAt] is `null` or strictly before [requiredFrom] (defaults to
///   [kEmailVerificationRequiredFrom]).
bool emailVerificationRequired({
  required bool emailVerified,
  required String? email,
  required DateTime? createdAt,
  DateTime? requiredFrom,
}) {
  if (emailVerified) return false;

  final trimmedEmail = email?.trim().toLowerCase() ?? '';
  final atIndex = trimmedEmail.lastIndexOf('@');
  if (atIndex >= 0 && atIndex < trimmedEmail.length - 1) {
    final domain = trimmedEmail.substring(atIndex + 1);
    if (kVerificationExemptDomains.contains(domain)) {
      return false;
    }
  }

  if (createdAt == null) return false;
  final cutoff = requiredFrom ?? kEmailVerificationRequiredFrom;
  if (createdAt.toUtc().isBefore(cutoff.toUtc())) return false;

  return true;
}

/// Convenience wrapper reading [User.emailVerified], [User.email], and
/// `user.metadata.creationTime` from a FirebaseAuth [User].
bool userNeedsEmailVerification(User? user, {DateTime? requiredFrom}) {
  if (user == null) return false;
  return emailVerificationRequired(
    emailVerified: user.emailVerified,
    email: user.email,
    createdAt: user.metadata.creationTime,
    requiredFrom: requiredFrom,
  );
}
