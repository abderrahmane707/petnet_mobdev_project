import 'package:petnet_mobdev_project/core/config/plan_config.dart';

/// The one rule for "may this user post another animal?".
/// Returns null when there is no limit.
int? activeListingLimit({required String role, required bool hasPlus}) {
  if (role.trim().toLowerCase() == 'shelter') {
    return hasPlus ? null : PlanConfig.freeShelterLimit;
  }
  return PlanConfig.ownerLimit;
}

bool canPost({
  required String role,
  required bool hasPlus,
  required int activeCount,
}) {
  final limit = activeListingLimit(role: role, hasPlus: hasPlus);
  return limit == null || activeCount < limit;
}
