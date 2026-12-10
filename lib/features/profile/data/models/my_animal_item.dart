class MyAnimalItem {
  final String id;
  final String name;
  final String species;
  final String ageLabel;
  final String image;
  final String status;
  final bool isUrgent;

  const MyAnimalItem({
    required this.id,
    required this.name,
    required this.species,
    required this.ageLabel,
    required this.image,
    required this.status,
    required this.isUrgent,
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
    );
  }
}