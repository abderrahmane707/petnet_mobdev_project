// Protects the rule deciding whether a signed-in user may send an adoption or
// foster request for an animal across details, request form, and urgent list.

import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/requests/data/request_rules.dart';

Animal _fakeAnimal({
  String? ownerId = 'owner_1',
  AnimalStatus status = AnimalStatus.available,
}) =>
    Animal(
      id: 'a_1',
      name: 'Bella',
      species: 'Dog',
      sex: 'Female',
      size: 'Medium',
      ageLabel: '2 years',
      distanceKm: 5,
      image: '',
      shelterName: 'Shelter',
      location: 'Alger',
      ownerId: ownerId,
      status: status,
    );

void main() {
  group('requestBlockReasonForAnimal / canSendRequestForAnimal', () {
    test('allows requesting another user\'s available or pending animal', () {
      expect(
        canSendRequestForAnimal(
          _fakeAnimal(ownerId: 'owner_1', status: AnimalStatus.available),
          currentUserId: 'adopter_1',
        ),
        isTrue,
      );
      expect(
        canSendRequestForAnimal(
          _fakeAnimal(ownerId: 'owner_1', status: AnimalStatus.pending),
          currentUserId: 'adopter_1',
        ),
        isTrue,
      );
      expect(
        requestBlockReasonForAnimal(
          _fakeAnimal(ownerId: 'owner_1', status: AnimalStatus.available),
          currentUserId: 'adopter_1',
        ),
        isNull,
      );
    });

    test('refuses missing owner id', () {
      final noOwner = _fakeAnimal(ownerId: null);
      final emptyOwner = _fakeAnimal(ownerId: '   ');
      expect(
        requestBlockReasonForAnimal(noOwner, currentUserId: 'adopter_1'),
        RequestBlockReason.missingOwner,
      );
      expect(
        canSendRequestForAnimal(emptyOwner, currentUserId: 'adopter_1'),
        isFalse,
      );
    });

    test('refuses own animal', () {
      final own = _fakeAnimal(ownerId: 'user_42');
      expect(
        requestBlockReasonForAnimal(own, currentUserId: 'user_42'),
        RequestBlockReason.ownAnimal,
      );
      expect(
        canSendRequestForAnimal(own, currentUserId: 'user_42'),
        isFalse,
      );
    });

    test('refuses adopted and deleted animals', () {
      final adopted = _fakeAnimal(status: AnimalStatus.adopted);
      final deleted = _fakeAnimal(status: AnimalStatus.deleted);
      expect(
        requestBlockReasonForAnimal(adopted, currentUserId: 'adopter_1'),
        RequestBlockReason.adopted,
      );
      expect(
        requestBlockReasonForAnimal(deleted, currentUserId: 'adopter_1'),
        RequestBlockReason.deleted,
      );
      expect(
        canSendRequestForAnimal(adopted, currentUserId: 'adopter_1'),
        isFalse,
      );
      expect(
        canSendRequestForAnimal(deleted, currentUserId: 'adopter_1'),
        isFalse,
      );
    });
  });
}
