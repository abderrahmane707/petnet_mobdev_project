// Protects AnimalsSync per-change decisions: removed changes are ignored,
// pending server timestamps are skipped, deleted status removes the local row,
// and added or modified documents upsert.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_logic.dart';

void main() {
  group('decideAnimalSyncAction', () {
    final nowTs = Timestamp.fromMillisecondsSinceEpoch(1700000000000);

    test('ignores removed document changes', () {
      expect(
        decideAnimalSyncAction(
          isRemoved: true,
          data: {
            CloudPaths.status: 'available',
            CloudPaths.updatedAt: nowTs,
          },
        ),
        AnimalSyncAction.ignoreRemoved,
      );
      expect(
        decideAnimalSyncAction(
          isRemoved: true,
          data: {
            CloudPaths.status: 'deleted',
            CloudPaths.updatedAt: nowTs,
          },
        ),
        AnimalSyncAction.ignoreRemoved,
      );
    });

    test('skips null data and pending server timestamps', () {
      expect(
        decideAnimalSyncAction(isRemoved: false, data: null),
        AnimalSyncAction.skipPending,
      );
      expect(
        decideAnimalSyncAction(
          isRemoved: false,
          data: {CloudPaths.status: 'available'},
        ),
        AnimalSyncAction.skipPending,
      );
      expect(
        decideAnimalSyncAction(
          isRemoved: false,
          data: {
            CloudPaths.status: 'available',
            CloudPaths.updatedAt: null,
          },
        ),
        AnimalSyncAction.skipPending,
      );
    });

    test('deletes local row when cloud status is deleted', () {
      expect(
        decideAnimalSyncAction(
          isRemoved: false,
          data: {
            CloudPaths.status: 'deleted',
            CloudPaths.updatedAt: nowTs,
          },
        ),
        AnimalSyncAction.deleteLocal,
      );
      expect(
        decideAnimalSyncAction(
          isRemoved: false,
          data: {
            CloudPaths.status: ' DELETED ',
            CloudPaths.updatedAt: 1700000000000,
          },
        ),
        AnimalSyncAction.deleteLocal,
      );
    });

    test('upserts available, pending, and adopted documents', () {
      for (final status in const ['available', 'pending', 'adopted']) {
        expect(
          decideAnimalSyncAction(
            isRemoved: false,
            data: {
              CloudPaths.status: status,
              CloudPaths.updatedAt: nowTs,
            },
          ),
          AnimalSyncAction.upsert,
        );
      }
    });
  });
}
