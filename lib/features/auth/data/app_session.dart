import 'package:flutter/foundation.dart';

/// In-memory session state for the static MVP (no backend).
class AppSession extends ChangeNotifier {
  String _fullName = '';
  String _wilaya = '';

  String get fullName => _fullName;
  String get wilaya => _wilaya;

  String? get firstName {
    final parts = _fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return null;
    return parts.first;
  }

  String get greeting {
    final first = firstName;
    return first == null ? 'Welcome to PetNet' : 'Welcome, $first';
  }

  String get displayWilaya =>
      _wilaya.trim().isEmpty ? 'Alger' : _wilaya.trim();

  void updateSignup({required String fullName, required String wilaya}) {
    _fullName = fullName.trim();
    _wilaya = wilaya.trim();
    notifyListeners();
  }

  void clear() {
    if (_fullName.isEmpty && _wilaya.isEmpty) return;
    _fullName = '';
    _wilaya = '';
    notifyListeners();
  }
}

final AppSession appSession = AppSession();
