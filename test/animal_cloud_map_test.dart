import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';

void _expectSameCloudFields(Animal actual, Animal expected) {
  expect(actual.id, expected.id);
  expect(actual.name, expected.name);
  expect(actual.species, expected.species);
  expect(actual.breed, expected.breed);
  expect(actual.sex, expected.sex);
  expect(actual.size, expected.size);
  expect(actual.ageLabel, expected.ageLabel);
  expect(actual.status, expected.status);
  expect(actual.isUrgent, expected.isUrgent);
  expect(actual.condition, expected.condition);
  expect(actual.shelterName, expected.shelterName);
  expect(actual.ownerName, expected.ownerName);
  expect(actual.ownerId, expected.ownerId);
  expect(actual.wilaya, expected.wilaya);
  expect(actual.location, expected.location);
  expect(actual.health, expected.health);
  expect(actual.temperament, expected.temperament);
  expect(actual.story, expected.story);
  expect(actual.photoCount, expected.photoCount);
  expect(actual.thumb, expected.thumb);
  expect(actual.createdAt, expected.createdAt);
  expect(actual.updatedAt, expected.updatedAt);
}

Animal _fullAnimal({
  AnimalStatus status = AnimalStatus.available,
  int? createdAt,
  int? updatedAt,
  Uint8List? thumb,
}) {
  return Animal(
    id: 'animal_1',
    name: 'Bella',
    species: 'Dog',
    breed: 'Mixed Terrier',
    sex: 'Female',
    size: 'Medium',
    ageLabel: '2 years',
    distanceKm: 12.5,
    image: 'assets/images/rami.png',
    shelterName: 'Refuge El Rifq',
    location: 'El Biar, Alger',
    status: status,
    isUrgent: true,
    condition: 'Injured',
    waitingDays: 99,
    health: 'Vaccinated',
    temperament: 'Gentle and playful',
    story: 'Found near a park.',
    ownerId: 'owner_123',
    ownerName: 'Amina',
    wilaya: 'Alger',
    photoCount: 3,
    thumb: thumb ?? Uint8List.fromList([1, 2, 3, 4, 250]),
    createdAt: createdAt ??
        DateTime.now().subtract(const Duration(days: 5)).millisecondsSinceEpoch,
    updatedAt: updatedAt ??
        DateTime.now().subtract(const Duration(days: 1)).millisecondsSinceEpoch,
  );
}

void main() {
  group('Animal cloud mapping', () {
    test('round-trips a full Animal through toCloudMap and fromCloudMap', () {
      final original = _fullAnimal();
      final map = original.toCloudMap();

      // Excluded fields must not be inside the cloud document map.
      expect(map.containsKey('id'), isFalse);
      expect(map.containsKey('image'), isFalse);
      expect(map.containsKey('distanceKm'), isFalse);
      expect(map.containsKey('waitingDays'), isFalse);

      // Binary and timestamp fields are encoded for Firestore.
      expect(map[CloudPaths.thumb], isA<Blob>());
      expect(map[CloudPaths.createdAt], isA<Timestamp>());
      expect(map[CloudPaths.updatedAt], isA<Timestamp>());

      final decoded = Animal.fromCloudMap(original.id, map);
      _expectSameCloudFields(decoded, original);

      // Local-only / computed fields.
      expect(decoded.image, '');
      expect(decoded.distanceKm, 0.0);
      expect(decoded.waitingDays, inInclusiveRange(4, 6));
    });

    test('round-trips every AnimalStatus value', () {
      for (final status in AnimalStatus.values) {
        final original = _fullAnimal(status: status);
        final map = original.toCloudMap();
        expect(map[CloudPaths.status], status.name);

        final decoded = Animal.fromCloudMap(original.id, map);
        expect(decoded.status, status);
      }
    });

    test('fromCloudMap on an empty map does not throw and uses defaults', () {
      final animal = Animal.fromCloudMap('empty_1', const {});

      expect(animal.id, 'empty_1');
      expect(animal.name, '');
      expect(animal.species, '');
      expect(animal.breed, '');
      expect(animal.sex, '');
      expect(animal.size, '');
      expect(animal.ageLabel, '');
      expect(animal.status, AnimalStatus.available);
      expect(animal.isUrgent, isFalse);
      expect(animal.condition, isNull);
      expect(animal.shelterName, '');
      expect(animal.ownerName, isNull);
      expect(animal.ownerId, isNull);
      expect(animal.wilaya, isNull);
      expect(animal.location, '');
      expect(animal.health, '');
      expect(animal.temperament, '');
      expect(animal.story, '');
      expect(animal.photoCount, 0);
      expect(animal.thumb, isNull);
      expect(animal.createdAt, isNull);
      expect(animal.updatedAt, isNull);
      expect(animal.image, '');
      expect(animal.distanceKm, 0.0);
      expect(animal.waitingDays, 0);
    });

    test('unknown or invalid status falls back to available', () {
      for (final raw in ['archived', '', null, 42]) {
        final animal = Animal.fromCloudMap('s_1', {CloudPaths.status: raw});
        expect(animal.status, AnimalStatus.available);
      }
    });

    test('thumb accepts Blob, Uint8List, and List<int>', () {
      final bytes = Uint8List.fromList([10, 20, 30, 40]);

      final fromBlob = Animal.fromCloudMap(
        't_blob',
        {CloudPaths.thumb: Blob(bytes)},
      );
      expect(fromBlob.thumb, bytes);

      final fromUint8 = Animal.fromCloudMap(
        't_uint8',
        {CloudPaths.thumb: bytes},
      );
      expect(fromUint8.thumb, bytes);

      final fromList = Animal.fromCloudMap(
        't_list',
        {CloudPaths.thumb: <int>[10, 20, 30, 40]},
      );
      expect(fromList.thumb, bytes);
    });

    test('timestamps accept Timestamp and int', () {
      const createdMs = 1700000000000;
      const updatedMs = 1700086400000;

      final fromTimestamp = Animal.fromCloudMap('ts_obj', {
        CloudPaths.createdAt: Timestamp.fromMillisecondsSinceEpoch(createdMs),
        CloudPaths.updatedAt: Timestamp.fromMillisecondsSinceEpoch(updatedMs),
      });
      expect(fromTimestamp.createdAt, createdMs);
      expect(fromTimestamp.updatedAt, updatedMs);

      final fromInt = Animal.fromCloudMap('ts_int', {
        CloudPaths.createdAt: createdMs,
        CloudPaths.updatedAt: updatedMs,
      });
      expect(fromInt.createdAt, createdMs);
      expect(fromInt.updatedAt, updatedMs);
    });
  });
}
