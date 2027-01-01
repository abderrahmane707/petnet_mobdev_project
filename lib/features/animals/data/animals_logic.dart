import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/utils/distance.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';

enum AnimalSort { nearest, farthest, name }

/// Decision for a single Firestore change event processed by `AnimalsSync`.
enum AnimalSyncAction { ignoreRemoved, skipPending, deleteLocal, upsert }

/// Computes the distance between [userWilaya] and [animal]'s wilaya (falling
/// back to parsing [animal.location]). Unknown distances become `-1.0`.
Animal withComputedDistance(Animal animal, String? userWilaya) {
  final rawWilaya = animal.wilaya?.trim();
  final animalWilaya = (rawWilaya != null && rawWilaya.isNotEmpty)
      ? rawWilaya
      : wilayaFromLocation(animal.location);
  final computed = distanceBetweenWilayas(userWilaya, animalWilaya);
  final distance = computed ?? (animal.distanceKm > 0 ? animal.distanceKm : -1.0);
  return animal.withDistance(distance);
}

int compareAnimalsByName(Animal a, Animal b) =>
    a.name.toLowerCase().compareTo(b.name.toLowerCase());

/// Compares two animals according to [sort]. Unknown distances always go last,
/// and ties fall back to case-insensitive alphabetical name ordering.
int compareAnimals(Animal a, Animal b, AnimalSort sort) {
  if (sort == AnimalSort.name) {
    return compareAnimalsByName(a, b);
  }
  final aKnown = a.hasDistance;
  final bKnown = b.hasDistance;
  if (aKnown != bKnown) {
    return aKnown ? -1 : 1;
  }
  if (!aKnown && !bKnown) {
    return compareAnimalsByName(a, b);
  }
  final cmp = sort == AnimalSort.nearest
      ? a.distanceKm.compareTo(b.distanceKm)
      : b.distanceKm.compareTo(a.distanceKm);
  return cmp != 0 ? cmp : compareAnimalsByName(a, b);
}

/// Computes distances from [userWilaya] for each animal and returns a sorted
/// list according to [sort].
List<Animal> withComputedDistancesAndSort(
  Iterable<Animal> animals,
  String? userWilaya,
  AnimalSort sort,
) {
  final list = animals
      .map((animal) => withComputedDistance(animal, userWilaya))
      .toList();
  list.sort((a, b) => compareAnimals(a, b, sort));
  return list;
}

int? _parseMillis(Object? value) {
  if (value is Timestamp) return value.millisecondsSinceEpoch;
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

/// Determines how `AnimalsSync` should handle a single Firestore document
/// change event.
AnimalSyncAction decideAnimalSyncAction({
  required bool isRemoved,
  required Map<String, dynamic>? data,
}) {
  if (isRemoved) return AnimalSyncAction.ignoreRemoved;
  if (data == null) return AnimalSyncAction.skipPending;
  if (_parseMillis(data[CloudPaths.updatedAt]) == null) {
    return AnimalSyncAction.skipPending;
  }
  final rawStatus = data[CloudPaths.status];
  final status = rawStatus is String ? rawStatus.trim().toLowerCase() : '';
  if (status == AnimalStatus.deleted.name) {
    return AnimalSyncAction.deleteLocal;
  }
  return AnimalSyncAction.upsert;
}
