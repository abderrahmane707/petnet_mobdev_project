/// One document of `subscriptions`.
class SubscriptionRecord {
  final String id;
  final String status; // pending | active | rejected
  final DateTime? createdAt; // null while the server time is not known yet
  final DateTime? planUntil;

  const SubscriptionRecord({
    required this.id,
    required this.status,
    this.createdAt,
    this.planUntil,
  });
}

enum PlanStatus { none, pending, active, expired, rejected }

/// What the app needs to know about the signed-in user's plan.
class SubscriptionInfo {
  final bool hasPlus;
  final DateTime? planUntil;
  final String? activeId;

  /// State of the plan, shown on "Manage subscription".
  final PlanStatus status;

  /// A request (first one or renewal) is waiting for the admin.
  final bool hasPendingRequest;

  const SubscriptionInfo({
    this.hasPlus = false,
    this.planUntil,
    this.activeId,
    this.status = PlanStatus.none,
    this.hasPendingRequest = false,
  });

  /// Pure function, so plan expiry can be unit tested (task B14).
  factory SubscriptionInfo.from(
      List<SubscriptionRecord> records, DateTime now) {
    if (records.isEmpty) return const SubscriptionInfo();

    // Newest first. No server time yet means "just sent".
    final sorted = [...records]..sort(
        (a, b) => (b.createdAt ?? now).compareTo(a.createdAt ?? now));
    final pending = sorted.any((r) => r.status == 'pending');

    // The approval that lasts the longest.
    SubscriptionRecord? best;
    for (final r in sorted) {
      final until = r.planUntil;
      if (r.status != 'active' || until == null) continue;
      if (best == null || until.isAfter(best.planUntil!)) best = r;
    }

    final hasPlus = best != null && best.planUntil!.isAfter(now);
    final PlanStatus status;
    if (hasPlus) {
      status = PlanStatus.active;
    } else if (sorted.first.status == 'pending') {
      status = PlanStatus.pending;
    } else if (sorted.first.status == 'rejected') {
      status = PlanStatus.rejected;
    } else {
      status = best != null ? PlanStatus.expired : PlanStatus.pending;
    }

    return SubscriptionInfo(
      hasPlus: hasPlus,
      planUntil: best?.planUntil,
      activeId: hasPlus ? best?.id : null,
      status: status,
      hasPendingRequest: pending,
    );
  }
}
