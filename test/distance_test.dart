import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/core/constants/wilaya_coordinates.dart';
import 'package:petnet_mobdev_project/core/constants/wilayas.dart';
import 'package:petnet_mobdev_project/core/utils/distance.dart';

void main() {
  group('kWilayaCoordinates', () {
    test('contains coordinates for every wilaya in kWilayas', () {
      expect(kWilayaCoordinates.length, kWilayas.length);
      for (final wilaya in kWilayas) {
        expect(
          kWilayaCoordinates.containsKey(wilaya),
          isTrue,
          reason: 'Missing coordinates for wilaya: $wilaya',
        );
      }
    });
  });

  group('distanceBetweenWilayas', () {
    test('returns 0 for the same wilaya (including normalized variants)', () {
      expect(distanceBetweenWilayas('Alger', 'Alger'), 0);
      expect(distanceBetweenWilayas('Béjaïa', 'bejaia'), 0);
      expect(distanceBetweenWilayas('  Sétif  ', 'SETIF'), 0);
    });

    test('returns symmetric distances', () {
      expect(
        distanceBetweenWilayas('Alger', 'Oran'),
        distanceBetweenWilayas('Oran', 'Alger'),
      );
      expect(
        distanceBetweenWilayas('Béjaïa', 'Tamanrasset'),
        distanceBetweenWilayas('Tamanrasset', 'Bejaia'),
      );
    });

    test('returns null for null, empty, or unknown names', () {
      expect(distanceBetweenWilayas(null, 'Alger'), isNull);
      expect(distanceBetweenWilayas('Alger', null), isNull);
      expect(distanceBetweenWilayas('', 'Alger'), isNull);
      expect(distanceBetweenWilayas('Alger', '   '), isNull);
      expect(distanceBetweenWilayas('UnknownCity', 'Alger'), isNull);
      expect(distanceBetweenWilayas('Alger', 'Atlantis'), isNull);
    });

    test('matches expected distance ranges for known Algerian city pairs', () {
      expect(distanceBetweenWilayas('Alger', 'Oran'), inInclusiveRange(330, 380));
      expect(
        distanceBetweenWilayas('Alger', 'Constantine'),
        inInclusiveRange(300, 345),
      );
      expect(
        distanceBetweenWilayas('Alger', 'Tamanrasset'),
        inInclusiveRange(1500, 1650),
      );
      expect(distanceBetweenWilayas('Alger', 'Blida'), inInclusiveRange(30, 50));
    });
  });

  group('wilayaFromLocation', () {
    test('extracts canonical wilaya name from comma-separated locations', () {
      expect(wilayaFromLocation('El Biar, Alger'), 'Alger');
      expect(wilayaFromLocation('Oran'), 'Oran');
      expect(wilayaFromLocation('Béjaïa'), 'Béjaïa');
      expect(wilayaFromLocation('Centre-ville, bejaia'), 'Béjaïa');
    });

    test('returns null for unknown, null, or empty locations', () {
      expect(wilayaFromLocation('unknown place'), isNull);
      expect(wilayaFromLocation(null), isNull);
      expect(wilayaFromLocation(''), isNull);
      expect(wilayaFromLocation('   '), isNull);
    });
  });
}
