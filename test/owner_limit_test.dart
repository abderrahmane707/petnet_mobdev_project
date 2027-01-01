import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/core/config/posting_limits.dart';

void main() {
  test('owner limit is 5, even with Plus', () {
    for (final plus in [false, true]) {
      expect(canPost(role: 'owner', hasPlus: plus, activeCount: 4), isTrue);
      expect(canPost(role: 'owner', hasPlus: plus, activeCount: 5), isFalse);
    }
  });
}
