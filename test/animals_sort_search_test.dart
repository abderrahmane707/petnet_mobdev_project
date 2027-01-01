// Protects animal distance computation, sorting (nearest, farthest, name
// with unknown distances last), and SearchFilters matching rules.

import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_logic.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';

Animal _animal({
  required String id,
  required String name,
  String species = 'Dog',
  String breed = '',
  String sex = 'Male',
  String ageLabel = '2 years',
  double distanceKm = 0,
  String? wilaya,
  String location = 'Alger',
}) =>
    Animal(
      id: id,
      name: name,
      species: species,
      breed: breed,
      sex: sex,
      size: 'Medium',
      ageLabel: ageLabel,
      distanceKm: distanceKm,
      image: '',
      shelterName: 'Shelter',
      location: location,
      wilaya: wilaya,
    );

void main() {
  group('withComputedDistance', () {
    test('computes distance from user wilaya and falls back to location', () {
      final oran = _animal(
        id: '1',
        name: 'Bella',
        wilaya: 'Oran',
        location: 'Oran',
      );
      final computed = withComputedDistance(oran, 'Alger');
      expect(computed.distanceKm, inInclusiveRange(330, 380));

      final fromLocation = _animal(
        id: '2',
        name: 'Mina',
        wilaya: null,
        location: 'Centre, Blida',
      );
      expect(
        withComputedDistance(fromLocation, 'Alger').distanceKm,
        inInclusiveRange(30, 50),
      );
    });

    test('marks unknown distance as -1 when no stored positive distance exists',
        () {
      final unknown = _animal(
        id: '3',
        name: 'Mystery',
        wilaya: 'Atlantis',
        location: 'Nowhere',
        distanceKm: 0,
      );
      expect(withComputedDistance(unknown, 'Alger').distanceKm, -1.0);
    });
  });

  group('withComputedDistancesAndSort', () {
    final alger = _animal(id: 'a', name: 'Zed', wilaya: 'Alger');
    final blida = _animal(id: 'b', name: 'Mina', wilaya: 'Blida');
    final oran = _animal(id: 'c', name: 'Bella', wilaya: 'Oran');
    final unknownB = _animal(
      id: 'd',
      name: 'Coco',
      wilaya: 'UnknownCity',
      location: 'Unknown',
    );
    final unknownA = _animal(
      id: 'e',
      name: 'Alpha',
      wilaya: 'UnknownCity',
      location: 'Unknown',
    );

    test('orders nearest first with unknown distances last by name', () {
      final sorted = withComputedDistancesAndSort(
        [oran, unknownB, alger, unknownA, blida],
        'Alger',
        AnimalSort.nearest,
      );
      expect(
        sorted.map((a) => a.name).toList(),
        ['Zed', 'Mina', 'Bella', 'Alpha', 'Coco'],
      );
    });

    test('orders farthest first with unknown distances last by name', () {
      final sorted = withComputedDistancesAndSort(
        [alger, unknownB, blida, unknownA, oran],
        'Alger',
        AnimalSort.farthest,
      );
      expect(
        sorted.map((a) => a.name).toList(),
        ['Bella', 'Mina', 'Zed', 'Alpha', 'Coco'],
      );
    });

    test('orders by name alphabetically regardless of distance', () {
      final sorted = withComputedDistancesAndSort(
        [alger, unknownB, blida, oran, unknownA],
        'Alger',
        AnimalSort.name,
      );
      expect(
        sorted.map((a) => a.name).toList(),
        ['Alpha', 'Bella', 'Coco', 'Mina', 'Zed'],
      );
    });
  });

  group('SearchFilters.matches', () {
    final dog = _animal(
      id: '1',
      name: 'Rami',
      species: 'Dog',
      breed: 'Mixed Terrier',
      sex: 'Male',
    );
    final cat = _animal(
      id: '2',
      name: 'Mina',
      species: 'Cat',
      breed: 'Tabby',
      sex: 'Female',
    );
    final rabbit = _animal(
      id: '3',
      name: 'Snow',
      species: 'Rabbit',
      breed: 'Lop',
      sex: 'Female',
    );

    test('filters by species and sex', () {
      expect(
        const SearchFilters(species: 'Cats').apply([dog, cat, rabbit]),
        [cat],
      );
      expect(
        const SearchFilters(species: 'Rabbits').apply([dog, cat, rabbit]),
        [rabbit],
      );
      expect(
        const SearchFilters(sex: 'Female')
            .apply([dog, cat, rabbit])
            .map((a) => a.id),
        ['2', '3'],
      );
    });

    test('matches query against name, species, and breed case-insensitively',
        () {
      expect(const SearchFilters(query: 'rami').apply([dog, cat, rabbit]), [dog]);
      expect(const SearchFilters(query: 'CAT').apply([dog, cat, rabbit]), [cat]);
      expect(
        const SearchFilters(query: 'terrier').apply([dog, cat, rabbit]),
        [dog],
      );
      expect(const SearchFilters(query: 'zzz').apply([dog, cat, rabbit]), isEmpty);
    });
  });
}
