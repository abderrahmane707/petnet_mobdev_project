import 'package:petnet_mobdev_project/features/organizations/data/organization_data.dart';

enum DirectoryStatus { loading, done, error }

class DirectoryState {
  final DirectoryStatus status;
  final List<Organization> organizations;
  final String message;

  const DirectoryState({
    this.status = DirectoryStatus.loading,
    this.organizations = const [],
    this.message = '',
  });

  DirectoryState copyWith({
    DirectoryStatus? status,
    List<Organization>? organizations,
    String? message,
  }) {
    return DirectoryState(
      status: status ?? this.status,
      organizations: organizations ?? this.organizations,
      message: message ?? this.message,
    );
  }
}
