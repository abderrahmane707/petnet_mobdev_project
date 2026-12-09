import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';

enum AnimalsStatus { loading, done, error }

class AnimalsState {
  final AnimalsStatus status;
  final List<Animal> animals;
  final String message;

  const AnimalsState({
    this.status = AnimalsStatus.loading,
    this.animals = const [],
    this.message = '',
  });

  List<Animal> get urgent => animals.where((a) => a.isUrgent).toList();
  List<Animal> get nearby => animals.where((a) => !a.isUrgent).toList();

  AnimalsState copyWith({
    AnimalsStatus? status,
    List<Animal>? animals,
    String? message,
  }) {
    return AnimalsState(
      status: status ?? this.status,
      animals: animals ?? this.animals,
      message: message ?? this.message,
    );
  }
}
