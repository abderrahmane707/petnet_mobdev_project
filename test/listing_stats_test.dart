import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/listing_stats.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/my_animal_item.dart';

MyAnimalItem item(String status) => MyAnimalItem(
      id: status,
      name: 'Bella',
      species: 'Dog',
      ageLabel: '2 years',
      image: '',
      status: status,
      isUrgent: false,
    );

void main() {
  final now = DateTime(2027, 1, 1);

  test('adopted and deleted listings are not active', () {
    final stats = ListingStats(
      [item('available'), item('pending'), item('adopted'), item('deleted')],
      now: now,
    );
    expect(stats.active, 2);
    expect(stats.adopted, 1);
    expect(stats.total, 3);
  });
}
