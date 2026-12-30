import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_listener.dart';
import 'package:petnet_mobdev_project/features/plans/data/subscription_info.dart';

/// subscriptions (mine) -> [info]. This is the only source of `hasPlus`.
/// Firestore's own offline cache keeps it available without a connection.
class SubscriptionSync extends SyncListener {
  SubscriptionSync._();
  static final SubscriptionSync instance = SubscriptionSync._();

  SubscriptionInfo _info = const SubscriptionInfo();
  Timer? _expiry;
  List<SubscriptionRecord> _records = const [];

  SubscriptionInfo get info => _info;

  @override
  String get name => 'subscription';

  @override
  Future<void> start(String uid) async {
    // No orderBy: that would need a composite index. Sorted in memory.
    final query = FirebaseFirestore.instance
        .collection(CloudPaths.subscriptions)
        .where(CloudPaths.uid, isEqualTo: uid);
    track(query.snapshots().listen(
      (snapshot) {
        _records = [
          for (final doc in snapshot.docs) _record(doc.id, doc.data()),
        ];
        _refresh();
        // Only trust the server, so a cached value never announces anything.
        if (!snapshot.metadata.isFromCache) {
          unawaited(_announceApproval(uid));
        }
      },
      onError: (Object e) => log('$e'),
    ));
  }

  SubscriptionRecord _record(String id, Map<String, dynamic> data) =>
      SubscriptionRecord(
        id: id,
        status: (data[CloudPaths.status] as String?) ?? 'pending',
        createdAt: (data[CloudPaths.createdAt] as Timestamp?)?.toDate(),
        planUntil: (data[CloudPaths.planUntil] is Timestamp)
            ? (data[CloudPaths.planUntil] as Timestamp).toDate()
            : null,
      );

  /// Recomputes [info] and wakes up again when the plan runs out.
  void _refresh() {
    _expiry?.cancel();
    final now = DateTime.now();
    _info = SubscriptionInfo.from(_records, now);
    final until = _info.planUntil;
    if (_info.hasPlus && until != null) {
      // Timers are capped at one day, then re-armed.
      var wait = until.difference(now) + const Duration(seconds: 1);
      if (wait > const Duration(days: 1)) wait = const Duration(days: 1);
      _expiry = Timer(wait, _refresh);
    }
    notifyChanged();
  }

  /// Writes one "plan approved" notification per approval period. The fixed
  /// document id means restarts and second phones never repeat it.
  Future<void> _announceApproval(String uid) async {
    final id = _info.activeId;
    final until = _info.planUntil;
    if (!_info.hasPlus || id == null || until == null) return;
    try {
      final doc = FirebaseFirestore.instance
          .collection(CloudPaths.users)
          .doc(uid)
          .collection(CloudPaths.notificationsSub)
          .doc('plan_${id}_${until.millisecondsSinceEpoch}');
      if ((await doc.get()).exists) return;
      await doc.set({
        CloudPaths.kind: 'plan',
        CloudPaths.title: 'Community Plus is active',
        CloudPaths.body: 'Your subscription was approved.',
        CloudPaths.animalId: null,
        CloudPaths.read: false,
        CloudPaths.createdAt: FieldValue.serverTimestamp(),
      });
    } catch (e) {
      log('approval notification failed: $e');
    }
  }

  /// Called when the app comes back to the front: timers may have been paused.
  void recheck() => _refresh();

  @override
  Future<void> stop() async {
    _expiry?.cancel();
    await super.stop();
  }

  @override
  Future<void> clearLocal() async {
    _records = const [];
    _refresh();
  }
}
