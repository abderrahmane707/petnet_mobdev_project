import '../data/models/user_model.dart';

enum ProfileStatus { loading, done, error }

class ProfileState {
  final ProfileStatus status;
  final UserModel user;
  final String message;

  const ProfileState({
    required this.status,
    this.user = UserModel.empty,
    this.message = '',
  });

  const ProfileState.loading() : this(status: ProfileStatus.loading);
}
