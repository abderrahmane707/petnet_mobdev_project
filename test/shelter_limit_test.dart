import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/core/config/posting_limits.dart';

void main() {
  test('free shelter limit is 2, Plus is unlimited', () {
    expect(canPost(role: 'shelter', hasPlus: false, activeCount: 1), isTrue);
    expect(canPost(role: 'shelter', hasPlus: false, activeCount: 2), isFalse);
    expect(canPost(role: 'shelter', hasPlus: true, activeCount: 50), isTrue);
  });
}
