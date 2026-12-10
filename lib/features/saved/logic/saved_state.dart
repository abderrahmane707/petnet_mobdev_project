enum SavedStatus { loading, done, error }

class SavedState {
  final SavedStatus status;
  final Set<String> savedIds;
  final String message;

  const SavedState({
    this.status = SavedStatus.loading,
    this.savedIds = const {},
    this.message = '',
  });

  bool isSaved(String id) => savedIds.contains(id);

  SavedState copyWith({
    SavedStatus? status,
    Set<String>? savedIds,
    String? message,
  }) {
    return SavedState(
      status: status ?? this.status,
      savedIds: savedIds ?? this.savedIds,
      message: message ?? this.message,
    );
  }
}
