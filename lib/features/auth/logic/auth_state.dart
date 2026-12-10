enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthState {
  final AuthStatus status;
  final String? uid;
  final String? role;
  final String message;

  const AuthState({
    this.status = AuthStatus.initial,
    this.uid,
    this.role,
    this.message = '',
  });

  AuthState copyWith({
    AuthStatus? status,
    String? uid,
    String? role,
    String? message,
    bool clearSession = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      uid: clearSession ? null : (uid ?? this.uid),
      role: clearSession ? null : (role ?? this.role),
      message: message ?? this.message,
    );
  }
}
