import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/profile/data/profile_validators.dart';

void main() {
  test('profile phone is optional, wilaya is required', () {
    expect(validateProfilePhone(''), isNull);
    expect(validateProfilePhone('0550123456'), isNull);
    expect(validateProfilePhone('12345'), isNotNull);
    expect(validateProfileWilaya(''), isNotNull);
    expect(validateProfileWilaya('Alger'), isNull);
  });
}
