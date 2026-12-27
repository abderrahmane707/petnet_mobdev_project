import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/saved/data/saved_sync.dart';

void main() {
  group('computeSavedDiff', () {
    test('computes adds and removes when snapshot is from server', () {
      final diff = computeSavedDiff(
        {'a', 'b'},
        {'b', 'c', 'd'},
        fromCache: false,
      );
      expect(diff.toAdd, {'c', 'd'});
      expect(diff.toRemove, {'a'});
    });

    test('computes only adds when local is empty', () {
      final diff = computeSavedDiff(
        {},
        {'a', 'b'},
        fromCache: false,
      );
      expect(diff.toAdd, {'a', 'b'});
      expect(diff.toRemove, isEmpty);
    });

    test('computes only removes when remote is empty on server snapshot', () {
      final diff = computeSavedDiff(
        {'a', 'b'},
        {},
        fromCache: false,
      );
      expect(diff.toAdd, isEmpty);
      expect(diff.toRemove, {'a', 'b'});
    });

    test('returns empty diff when local and remote match', () {
      final diff = computeSavedDiff(
        {'a', 'b'},
        {'b', 'a'},
        fromCache: false,
      );
      expect(diff.toAdd, isEmpty);
      expect(diff.toRemove, isEmpty);
    });

    test('never removes items when fromCache is true', () {
      final diff = computeSavedDiff(
        {'a', 'b'},
        {'c'},
        fromCache: true,
      );
      expect(diff.toAdd, {'c'});
      expect(diff.toRemove, isEmpty);
    });

    test('returns empty remove set even for empty remote cache snapshot', () {
      final diff = computeSavedDiff(
        {'a', 'b'},
        {},
        fromCache: true,
      );
      expect(diff.toAdd, isEmpty);
      expect(diff.toRemove, isEmpty);
    });
  });
}
