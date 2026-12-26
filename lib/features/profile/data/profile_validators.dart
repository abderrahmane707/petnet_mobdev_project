String? validateProfileName(String? value) {
  final text = (value ?? '').trim();
  if (text.isEmpty) return 'Enter your full name';
  if (text.length < 3) return 'Use at least 3 letters';
  return null;
}

String? validateProfileEmail(String? value) {
  final text = (value ?? '').trim();
  if (text.isEmpty) return 'Enter your email';
  final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text);
  return valid ? null : 'Enter a valid email';
}

String? validateProfilePhone(String? value) {
  final text = (value ?? '').trim();
  if (text.isEmpty) return null; // the phone is optional
  final valid = RegExp(r'^0[567]\d{8}$').hasMatch(text);
  return valid ? null : 'Use 10 digits, like 0550123456';
}

String? validateProfileWilaya(String? value) {
  final text = (value ?? '').trim();
  return text.isEmpty ? 'Enter your location' : null;
}