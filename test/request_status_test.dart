import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/requests/data/request_rules.dart';

void main() {
  test('only a pending request can change', () {
    expect(canChangeRequestStatus('pending', 'accepted'), isTrue);
    expect(canChangeRequestStatus('pending', 'declined'), isTrue);
    expect(canChangeRequestStatus('pending', 'cancelled'), isTrue);
    expect(canChangeRequestStatus('accepted', 'declined'), isFalse);
    expect(canChangeRequestStatus('declined', 'accepted'), isFalse);
    expect(canChangeRequestStatus('pending', 'pending'), isFalse);
  });
}
