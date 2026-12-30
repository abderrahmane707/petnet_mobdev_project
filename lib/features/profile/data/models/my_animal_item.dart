import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';

class MyAnimalItem {
  final String id;
  final String name;
  final String species;
  final String ageLabel;
  final String image;
  final String status;
  final bool isUrgent;

  final int? updatedAt;

  /// Full model, for the dashboard cards.
  final Animal? animal;

  const MyAnimalItem({
    required this.id,
    required this.name,
    required this.species,
    required this.ageLabel,
    required this.image,
    required this.status,
    required this.isUrgent,
    this.updatedAt,
    this.animal,
  });

  factory MyAnimalItem.fromMap(Map<String, Object?> map) {
    return MyAnimalItem(
      id: map['id'] as String,
      name: (map['name'] as String?) ?? '',
      species: (map['species'] as String?) ?? '',
      ageLabel: (map['age_label'] as String?) ?? '',
      image: (map['image'] as String?) ?? '',
      status: (map['status'] as String?) ?? 'available',
      isUrgent: ((map['is_urgent'] as int?) ?? 0) == 1,
      updatedAt: int.tryParse('${map['updated_at'] ?? map['created_at']}'),
      animal: Animal.fromMap(map),
    );
  }
}