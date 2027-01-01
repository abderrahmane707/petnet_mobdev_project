/// Pure validation rules for sign-in, sign-up, and password reset.
///
/// Returns stable message codes matching `message_codes.dart` and
/// `message_translator.dart` (or `null` when valid).
const Set<String> kValidAuthRoles = {'adopter', 'owner', 'shelter'};
const int kMinAuthNameLength = 3;
const int kMinAuthPasswordLength = 8;

final RegExp _authEmailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

bool isValidAuthEmail(String email) => _authEmailRegex.hasMatch(email.trim());

/// Validates a user's full name.
///
/// Returns `'name'` when empty, `'name3'` when shorter than
/// [kMinAuthNameLength] (if [requireMinLength] is `true`), or `null`.
String? validateAuthName(String? value, {bool requireMinLength = true}) {
  final trimmed = (value ?? '').trim();
  if (trimmed.isEmpty) return 'name';
  if (requireMinLength && trimmed.length < kMinAuthNameLength) return 'name3';
  return null;
}

/// Validates an email address.
///
/// Returns `'email'` when empty, `'email_bad'` when malformed, or `null`.
String? validateAuthEmail(String? value) {
  final trimmed = (value ?? '').trim();
  if (trimmed.isEmpty) return 'email';
  if (!isValidAuthEmail(trimmed)) return 'email_bad';
  return null;
}

/// Validates a password.
///
/// Returns `'password'` when empty, `'password_min_8'` when shorter than
/// [kMinAuthPasswordLength] (if [requireMinLength] is `true`), or `null`.
String? validateAuthPassword(String? value, {bool requireMinLength = false}) {
  final text = value ?? '';
  if (text.isEmpty) return 'password';
  if (requireMinLength && text.length < kMinAuthPasswordLength) {
    return 'password_min_8';
  }
  return null;
}

/// Validates a selected wilaya name.
///
/// Returns `'wilaya_required'` when empty, or `null`.
String? validateAuthWilaya(String? value) {
  final trimmed = (value ?? '').trim();
  if (trimmed.isEmpty) return 'wilaya_required';
  return null;
}

/// Validates an account role (`adopter`, `owner`, or `shelter`).
///
/// Returns `'role_invalid'` when invalid, or `null`.
String? validateAuthRole(String? value) {
  final normalized = (value ?? '').trim().toLowerCase();
  if (!kValidAuthRoles.contains(normalized)) return 'role_invalid';
  return null;
}

/// Maps an auth validation code to its canonical fallback message key
/// registered in `message_codes.dart`.
String authValidationMessage(String code) => switch (code) {
      'name' => 'Enter your full name',
      'name3' => 'Use at least 3 letters for your name',
      'email' => 'Enter your email',
      'email_bad' => 'Invalid email address',
      'password' => 'Enter your password',
      'password_min_8' => 'Password must be at least 8 characters',
      'wilaya_required' => 'Choose your wilaya',
      'role_invalid' => 'Please choose a valid role',
      _ => 'Something went wrong, try again',
    };
