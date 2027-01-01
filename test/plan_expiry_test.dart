import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/plans/data/subscription_info.dart';

void main() {
  final now = DateTime(2027, 1, 1);

  test('Plus turns off when planUntil is in the past', () {
    SubscriptionInfo info(DateTime until) => SubscriptionInfo.from([
          SubscriptionRecord(id: 's1', status: 'active', planUntil: until),
        ], now);

    final valid = info(now.add(const Duration(days: 30)));
    expect(valid.hasPlus, isTrue);
    expect(valid.status, PlanStatus.active);

    final expired = info(now.subtract(const Duration(days: 1)));
    expect(expired.hasPlus, isFalse);
    expect(expired.status, PlanStatus.expired);
  });
}
