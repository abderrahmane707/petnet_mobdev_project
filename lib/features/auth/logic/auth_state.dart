enum AuthStatus { loading, done, error }

class AuthState {
  final AuthStatus status;
  final bool isSignedIn;
  final bool needsVerification;
  final String? userId;
  final String name;
  final String email;
  final String role;
  final String wilaya;
  final String message;

  const AuthState({
    this.status = AuthStatus.loading,
    this.isSignedIn = false,
    this.needsVerification = false,
    this.userId,
    this.name = '',
    this.email = '',
    this.role = 'adopter',
    this.wilaya = '',
    this.message = '',
  });

  String? get firstName {
    final parts = name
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
      wilaya.trim().isEmpty ? 'Alger' : wilaya.trim();

  AuthState copyWith({
    AuthStatus? status,
    bool? isSignedIn,
    bool? needsVerification,
    String? userId,
    bool clearUserId = false,
    String? name,
    String? email,
    String? role,
    String? wilaya,
    String? message,
  }) {
    return AuthState(
      status: status ?? this.status,
      isSignedIn: isSignedIn ?? this.isSignedIn,
      needsVerification: needsVerification ?? this.needsVerification,
      userId: clearUserId ? null : (userId ?? this.userId),
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      wilaya: wilaya ?? this.wilaya,
      message: message ?? this.message,
    );
  }
}
