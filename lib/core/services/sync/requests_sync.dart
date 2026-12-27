import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sqflite/sqflite.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_listener.dart';

/// requests/{id} -> local `requests`: the ones I received and the ones I sent.
class RequestsSync extends SyncListener {
  RequestsSync._();
  static final RequestsSync instance = RequestsSync._();

  @override
  String get name => 'requests';

  @override
  Future<void> start(String uid) async {
    void listen(String field, String direction) {
      final query = FirebaseFirestore.instance
          .collection(CloudPaths.requests)
          .where(field, isEqualTo: uid);
      track(query.snapshots().listen(
            (snapshot) => _apply(snapshot, direction),
            onError: (Object e) => log('$direction: $e'),
          ));
    }

    listen(CloudPaths.ownerId, 'received');
    listen(CloudPaths.requesterId, 'sent');
  }

  Future<void> _apply(
    QuerySnapshot<Map<String, dynamic>> snapshot,
    String direction,
  ) async {
    try {
      final db = await DbHelper.instance.database;
      for (final change in snapshot.docChanges) {
        final data = change.doc.data();
        if (data == null) continue;
        final created = (data[CloudPaths.createdAt] as Timestamp?)?.toDate() ??
            DateTime.now();
        final today = DateTime.now();
        final isToday = created.year == today.year &&
            created.month == today.month &&
            created.day == today.day;
        // The screens show "the other person" in requester_name.
        final other = direction == 'received'
            ? data[CloudPaths.requesterName]
            : data[CloudPaths.ownerName];
        await db.insert(
          'requests',
          {
            'id': change.doc.id,
            'animal_id': data[CloudPaths.animalId],
            'animal_name': data[CloudPaths.animalName],
            'requester_name': other,
            'type': data[CloudPaths.type],
            'status': data[CloudPaths.status],
            'message': data[CloudPaths.message],
            'direction': direction,
            'date': isToday
                ? 'Today'
                : '${created.day}/${created.month}/${created.year}',
            'owner_id': data[CloudPaths.ownerId],
            'requester_id': data[CloudPaths.requesterId],
            'created_at': '${created.millisecondsSinceEpoch}',
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      notifyChanged();
    } catch (e) {
      log('apply failed: $e');
    }
  }

  // The controller already clears the `requests` table.
  @override
  Future<void> clearLocal() async {}
}