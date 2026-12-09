enum AnimalStatus { available, pending, adopted }

class Animal {
  final String id;
  final String name;
  final String species; // Dog, Cat, Bird, Rabbit...
  final String breed;
  final String sex;
  final String size;
  final String ageLabel; // "2 years", "8 months"
  final double distanceKm;
  final AnimalStatus status;
  final bool isUrgent;
  final String? condition; // "Injured", "Abandoned"
  final String image;
  final String shelterName;
  final String location;
  final int waitingDays;
  final String health;
  final String temperament;
  final String story;
  final String? ownerId;
  final int? createdAt;

  const Animal({
    required this.id,
    required this.name,
    required this.species,
    this.breed = '',
    required this.sex,
    required this.size,
    required this.ageLabel,
    required this.distanceKm,
    required this.image,
    required this.shelterName,
    required this.location,
    this.status = AnimalStatus.available,
    this.isUrgent = false,
    this.condition,
    this.waitingDays = 0,
    this.health = '',
    this.temperament = '',
    this.story = '',
    this.ownerId,
    this.createdAt,
  });

  factory Animal.fromMap(Map<String, Object?> map) {
    return Animal(
      id: (map['id'] as String?) ?? '',
      name: (map['name'] as String?) ?? '',
      species: (map['species'] as String?) ?? '',
      breed: (map['breed'] as String?) ?? '',
      sex: (map['sex'] as String?) ?? '',
      size: (map['size'] as String?) ?? '',
      ageLabel: (map['age_label'] as String?) ?? '',
      distanceKm: (map['distance_km'] as num?)?.toDouble() ?? 0.0,
      status: _statusFromString(map['status'] as String?),
      isUrgent: ((map['is_urgent'] as num?)?.toInt() ?? 0) == 1,
      condition: map['condition'] as String?,
      image: (map['image'] as String?) ?? '',
      shelterName: (map['shelter_name'] as String?) ?? '',
      location: (map['location'] as String?) ?? '',
      waitingDays: (map['waiting_days'] as num?)?.toInt() ?? 0,
      health: (map['health'] as String?) ?? '',
      temperament: (map['temperament'] as String?) ?? '',
      story: (map['story'] as String?) ?? '',
      ownerId: map['owner_id'] as String?,
      createdAt: (map['created_at'] as num?)?.toInt(),
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'name': name,
      'species': species,
      'breed': breed,
      'sex': sex,
      'size': size,
      'age_label': ageLabel,
      'distance_km': distanceKm,
      'status': status.name,
      'is_urgent': isUrgent ? 1 : 0,
      'condition': condition,
      'image': image,
      'shelter_name': shelterName,
      'location': location,
      'waiting_days': waitingDays,
      'health': health,
      'temperament': temperament,
      'story': story,
      'owner_id': ownerId,
      'created_at': createdAt,
    };
  }

  static AnimalStatus _statusFromString(String? value) {
    switch (value?.trim().toLowerCase()) {
      case 'pending':
        return AnimalStatus.pending;
      case 'adopted':
        return AnimalStatus.adopted;
      case 'available':
      default:
        return AnimalStatus.available;
    }
  }

  String get distanceLabel => distanceKm == distanceKm.roundToDouble()
      ? '${distanceKm.toInt()} km'
      : '$distanceKm km';
}

extension AnimalFilters on Animal {
  /// Used by the species / category chips (All, Dogs, Cats, Birds, Other, Injured).
  bool matchesChip(String chip) {
    switch (chip) {
      case 'Dogs':
        return species == 'Dog';
      case 'Cats':
        return species == 'Cat';
      case 'Birds':
        return species == 'Bird';
      case 'Injured':
        return condition == 'Injured';
      case 'Other':
        return !['Dog', 'Cat', 'Bird'].contains(species);
      default:
        return true;
    }
  }
}