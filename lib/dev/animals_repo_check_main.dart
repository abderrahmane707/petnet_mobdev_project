import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_repository.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/search_filters.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DbHelper.instance.database;

  final repo = AnimalsRepository();

  final all = await repo.getAll();
  final firstThree = all
      .take(3)
      .map((a) => '${a.name} (${a.distanceKm} km)')
      .join(', ');
  debugPrint('[getAll] count=${all.length}; first 3: $firstThree');

  final labResults = await repo.search(query: 'lab');
  debugPrint(
    '[search("lab")] count=${labResults.length}; names=${labResults.map((a) => a.name).toList()}',
  );

  final catsResults = await repo.search(
    filters: const SearchFilters(species: 'Cats'),
  );
  debugPrint(
    '[search(species: Cats)] count=${catsResults.length}; names=${catsResults.map((a) => a.name).toList()}',
  );

  final farthestResults = await repo.search(sort: AnimalSort.farthest);
  debugPrint(
    '[search(sort: farthest)] ${farthestResults.map((a) => '${a.name} (${a.distanceKm} km)').toList()}',
  );

  final byNameResults = await repo.search(sort: AnimalSort.name);
  debugPrint(
    '[search(sort: name)] ${byNameResults.map((a) => a.name).toList()}',
  );

  final testId = AnimalsRepository.newId();
  final testAnimal = Animal(
    id: testId,
    name: 'Test Buddy',
    species: 'Dog',
    breed: 'Labrador',
    sex: 'Male',
    size: 'Medium',
    ageLabel: '1 year',
    distanceKm: 2.5,
    image: 'assets/images/rami.png',
    shelterName: 'Refuge El Rifq',
    location: 'Alger',
  );

  final insertRes = await repo.insert(testAnimal);
  debugPrint('[insert valid] state=${insertRes.state}, message="${insertRes.message}"');

  final fetched = await repo.getById(testId);
  debugPrint('[getById after insert] ${fetched?.id} -> ${fetched?.name}');

  final deleteRes = await repo.delete(testId);
  debugPrint('[delete] state=${deleteRes.state}, message="${deleteRes.message}"');

  final afterDelete = await repo.getById(testId);
  debugPrint('[getById after delete] $afterDelete');

  final invalidRes = await repo.insert(
    const Animal(
      id: 'invalid_test',
      name: '   ',
      species: 'Dog',
      sex: 'Male',
      size: 'Small',
      ageLabel: '1 year',
      distanceKm: 1.0,
      image: 'assets/images/rami.png',
      shelterName: 'Refuge El Rifq',
      location: 'Alger',
    ),
  );
  debugPrint('[insert invalid] state=${invalidRes.state}, message="${invalidRes.message}"');

  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(child: Text('Check the console')),
      ),
    ),
  );
}
