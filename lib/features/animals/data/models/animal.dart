import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';

// TODO(CloudPaths): add `static const String location = 'location';` to CloudPaths.
const String _locationField = 'location';

enum AnimalStatus { available, pending, adopted, deleted }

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
  final String? ownerName;
  final String? wilaya;
  final int photoCount;
  final Uint8List? thumb;
  final int? createdAt;
  final int? updatedAt;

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
    this.ownerName,
    this.wilaya,
    this.photoCount = 0,
    this.thumb,
    this.createdAt,
    this.updatedAt,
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
      ownerName: map['owner_name'] as String?,
      wilaya: map['wilaya'] as String?,
      thumb: _asThumbBytes(map['thumb']),
      createdAt: (map['created_at'] as num?)?.toInt(),
      updatedAt: (map['updated_at'] as num?)?.toInt(),
    );
  }

  /// Builds a Firestore document map (without the document id, `image`,
  /// `distanceKm`, or `waitingDays`).
  ///
  /// When [serverTimestamps] is `true`, `createdAt` (only if local [createdAt]
  /// is null) and `updatedAt` use [FieldValue.serverTimestamp].
  Map<String, dynamic> toCloudMap({bool serverTimestamps = false}) {
    return {
      CloudPaths.name: name,
      CloudPaths.species: species,
      CloudPaths.breed: breed,
      CloudPaths.sex: sex,
      CloudPaths.size: size,
      CloudPaths.ageLabel: ageLabel,
      CloudPaths.status: status.name,
      CloudPaths.isUrgent: isUrgent,
      CloudPaths.condition: condition,
      CloudPaths.shelterName: shelterName,
      CloudPaths.ownerName: ownerName,
      CloudPaths.ownerId: ownerId,
      CloudPaths.wilaya: wilaya,
      _locationField: location,
      CloudPaths.health: health,
      CloudPaths.temperament: temperament,
      CloudPaths.story: story,
      CloudPaths.photoCount: photoCount,
      CloudPaths.thumb: thumb != null ? Blob(thumb!) : null,
      CloudPaths.createdAt: createdAt != null
          ? Timestamp.fromMillisecondsSinceEpoch(createdAt!)
          : (serverTimestamps ? FieldValue.serverTimestamp() : null),
      CloudPaths.updatedAt: serverTimestamps
          ? FieldValue.serverTimestamp()
          : (updatedAt != null
              ? Timestamp.fromMillisecondsSinceEpoch(updatedAt!)
              : null),
    };
  }

  /// Null-safe parser for a Firestore `animals/{id}` document.
  /// Never throws on missing or unexpected field types.
  factory Animal.fromCloudMap(String id, Map<String, dynamic> data) {
    final createdAtMillis = _asTimestampMillis(data[CloudPaths.createdAt]);
    final waitingDays = createdAtMillis == null
        ? 0
        : _daysSince(createdAtMillis);

    return Animal(
      id: id,
      name: _asString(data[CloudPaths.name]),
      species: _asString(data[CloudPaths.species]),
      breed: _asString(data[CloudPaths.breed]),
      sex: _asString(data[CloudPaths.sex]),
      size: _asString(data[CloudPaths.size]),
      ageLabel: _asString(data[CloudPaths.ageLabel]),
      distanceKm: 0.0,
      status: _statusFromString(
        data[CloudPaths.status] is String
            ? data[CloudPaths.status] as String
            : null,
      ),
      isUrgent: _asBool(data[CloudPaths.isUrgent]),
      condition: _asNullableString(data[CloudPaths.condition]),
      image: '',
      shelterName: _asString(data[CloudPaths.shelterName]),
      location: _asString(data[_locationField]),
      waitingDays: waitingDays,
      health: _asString(data[CloudPaths.health]),
      temperament: _asString(data[CloudPaths.temperament]),
      story: _asString(data[CloudPaths.story]),
      ownerId: _asNullableString(data[CloudPaths.ownerId]),
      ownerName: _asNullableString(data[CloudPaths.ownerName]),
      wilaya: _asNullableString(data[CloudPaths.wilaya]),
      photoCount: _asInt(data[CloudPaths.photoCount]),
      thumb: _asThumbBytes(data[CloudPaths.thumb]),
      createdAt: createdAtMillis,
      updatedAt: _asTimestampMillis(data[CloudPaths.updatedAt]),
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
      case 'deleted':
        return AnimalStatus.deleted;
      case 'available':
      default:
        return AnimalStatus.available;
    }
  }

  static String _asString(Object? value) => value is String ? value : '';

  static String? _asNullableString(Object? value) =>
      value is String ? value : null;

  static int _asInt(Object? value) => value is num ? value.toInt() : 0;

  static bool _asBool(Object? value) => value is bool ? value : false;

  static int? _asTimestampMillis(Object? value) {
    if (value is Timestamp) return value.millisecondsSinceEpoch;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return null;
  }

  static Uint8List? _asThumbBytes(Object? value) {
    if (value is Blob) return value.bytes;
    if (value is Uint8List) return value;
    if (value is List<int>) return Uint8List.fromList(value);
    if (value is List) {
      final bytes = <int>[];
      for (final item in value) {
        if (item is int) {
          bytes.add(item);
        } else {
          return null;
        }
      }
      return Uint8List.fromList(bytes);
    }
    return null;
  }

  static int _daysSince(int millis) {
    final days = DateTime.now()
        .difference(DateTime.fromMillisecondsSinceEpoch(millis))
        .inDays;
    return days < 0 ? 0 : days;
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