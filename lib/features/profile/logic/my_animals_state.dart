import '../data/models/my_animal_item.dart';

enum MyAnimalsStatus { loading, done, error }

class MyAnimalsState {
  final MyAnimalsStatus status;
  final List<MyAnimalItem> items;
  final String message;

  const MyAnimalsState({
    required this.status,
    this.items = const [],
    this.message = '',
  });

  const MyAnimalsState.loading() : this(status: MyAnimalsStatus.loading);

  int get count => items.length;
}