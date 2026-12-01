import '../models/animal.dart';

const List<Animal> kAnimals = [
  Animal(
    id: 'rami',
    name: 'Rami',
    species: 'Dog',
    sex: 'Male',
    size: 'Medium',
    ageLabel: '2 years',
    distanceKm: 3.2,
    image: 'assets/images/rami.png',
    shelterName: 'Refuge El Rifq',
    location: 'El Biar, Alger',
    health: 'Vaccinated · Dewormed · Neutered',
    temperament:
        'Gentle, playful and wonderful with children. Loves quiet walks and sunny corners.',
    story:
        'Found near a neighborhood market, Rami has learned to trust and is ready for a patient family.',
  ),
  Animal(
    id: 'felfel',
    name: 'Felfel',
    species: 'Cat',
    sex: 'Male',
    size: 'Small',
    ageLabel: '8 months',
    distanceKm: 5,
    image: 'assets/images/felfel.png',
    shelterName: 'Refuge El Rifq',
    location: 'El Biar, Alger',
    isUrgent: true,
    condition: 'Abandoned',
    waitingDays: 5,
    health: 'Vaccinated · Dewormed',
    temperament: 'Curious, energetic and very affectionate.',
    story: 'Felfel was left outside a shelter gate and needs a home quickly.',
  ),
  Animal(
    id: 'mina',
    name: 'Mina',
    species: 'Cat',
    sex: 'Female',
    size: 'Medium',
    ageLabel: '1 year',
    distanceKm: 7.5,
    image: 'assets/images/mina.png',
    shelterName: 'Refuge El Rifq',
    location: 'El Biar, Alger',
    health: 'Vaccinated · Sterilized',
    temperament: 'Calm, independent and loves a warm blanket.',
    story: 'Mina grew up in a quiet home and would suit a relaxed household.',
  ),
  Animal(
    id: 'nougat',
    name: 'Nougat',
    species: 'Dog',
    sex: 'Female',
    size: 'Small',
    ageLabel: '4 years',
    distanceKm: 12,
    image: 'assets/images/nougat.png',
    shelterName: 'Refuge El Rifq',
    location: 'El Biar, Alger',
    isUrgent: true,
    condition: 'Injured',
    waitingDays: 12,
    health: 'Vaccinated · Treated for a leg injury',
    temperament: 'Sweet, patient and gentle with people.',
    story: 'Nougat was found injured and is recovering well. She needs a calm home.',
  ),
  Animal(
    id: 'louna',
    name: 'Louna',
    species: 'Cat',
    sex: 'Female',
    size: 'Small',
    ageLabel: '8 months',
    distanceKm: 6,
    image: 'assets/images/louna.png',
    shelterName: 'Paws of Oran',
    location: 'Oran',
    isUrgent: true,
    condition: 'Abandoned',
    waitingDays: 9,
    health: 'Vaccinated · Dewormed',
    temperament: 'Shy at first, then very cuddly.',
    story: 'Louna was abandoned as a kitten and is ready for a second chance.',
  ),
];

List<Animal> get urgentAnimals => kAnimals.where((a) => a.isUrgent).toList();
List<Animal> get nearbyAnimals => kAnimals.where((a) => !a.isUrgent).toList();

Animal findAnimal(String idOrName) {
  final target = idOrName.trim().toLowerCase();
  return kAnimals.firstWhere(
    (a) => a.id.toLowerCase() == target || a.name.toLowerCase() == target,
    orElse: () => kAnimals.first,
  );
}