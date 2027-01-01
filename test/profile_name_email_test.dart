import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/profile/data/profile_validators.dart';

void main() {
  test('profile name and email are validated', () {
    expect(validateProfileName('  '), isNotNull);
    expect(validateProfileName('Al'), isNotNull);
    expect(validateProfileName('Amina'), isNull);
    expect(validateProfileEmail('amina@'), isNotNull);
    expect(validateProfileEmail('amina@mail.com'), isNull);
  });
}
