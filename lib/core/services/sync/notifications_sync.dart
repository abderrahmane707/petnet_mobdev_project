import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sqflite/sqflite.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/services/notification_service.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_listener.dart';

/// users/{uid}/notifications -> local `notifications`, plus a phone
/// notification for each new one.
class NotificationsSync extends SyncListener {
  NotificationsSync._();
  static final NotificationsSync instance = NotificationsSync._();

  @override
  String get name => 'notifications';

  @override
  Future<void> start(String uid) async {
    final query = FirebaseFirestore.instance
        .collection(CloudPaths.users)
        .doc(uid)
        .collection(CloudPaths.notificationsSub)
        .orderBy(CloudPaths.createdAt, descending: true)
        .limit(50);
    // One event at a time, so the same notification is never shown twice.
    var queue = Future<void>.value();
    track(query.snapshots().listen(
          (snapshot) => queue = queue.then((_) => _apply(uid, snapshot)),
          onError: (Object e) => log('$e'),
        ));
  }

  int _millis(Map<String, dynamic> data) =>
      (data[CloudPaths.createdAt] as Timestamp?)?.millisecondsSinceEpoch ??
      DateTime.now().millisecondsSinceEpoch;

  Future<void> _apply(
    String uid,
    QuerySnapshot<Map<String, dynamic>> snapshot,
  ) async {
    try {
      final db = await DbHelper.instance.database;

      // Oldest first, so the newest row is inserted last and listed first.
      for (final change in snapshot.docChanges.reversed) {
        final id = change.doc.id;
        if (change.type == DocumentChangeType.removed) continue;
        final data = change.doc.data()!;
        final at = DateTime.fromMillisecondsSinceEpoch(_millis(data));
        final now = DateTime.now();
        final row = <String, Object?>{
          'kind': data[CloudPaths.kind] ?? 'request',
          'title': data[CloudPaths.title] ?? 'PetNet',
          'subtitle': data[CloudPaths.body] ?? '',
          'time': '${at.hour.toString().padLeft(2, '0')}:'
              '${at.minute.toString().padLeft(2, '0')}',
          'unread': data[CloudPaths.read] == true ? 0 : 1,
          'animal_id': data[CloudPaths.animalId],
          'conversation_id': data[CloudPaths.conversationId] is String
              ? data[CloudPaths.conversationId] as String
              : null,
          'is_today': at.year == now.year &&
                  at.month == now.month &&
                  at.day == now.day
              ? 1
              : 0,
          'remote_id': id,
          'created_at': '${at.millisecondsSinceEpoch}',
        };
        final updated = await db
            .update('notifications', row, where: 'id = ?', whereArgs: [id]);
        if (updated == 0) {
          await db.insert('notifications', {'id': id, ...row},
              conflictAlgorithm: ConflictAlgorithm.replace);
        }
      }

      await _showNew(db, uid, snapshot);
      notifyChanged();
    } catch (e) {
      log('apply failed: $e');
    }
  }

  /// Shows only what is newer than the last one shown on this phone, so a
  /// restart or a new login never replays old notifications.
  Future<void> _showNew(
    Database db,
    String uid,
    QuerySnapshot<Map<String, dynamic>> snapshot,
  ) async {
    final key = 'notif_last_$uid';
    final saved =
        await db.query('settings', where: 'key = ?', whereArgs: [key]);
    final last =
        saved.isEmpty ? null : int.tryParse('${saved.first['value']}');
    var newest = last ?? 0;

    final fresh = <QueryDocumentSnapshot<Map<String, dynamic>>>[];
    for (final doc in snapshot.docs) {
      final at = _millis(doc.data());
      if (at > newest) newest = at;
      if (last != null && at > last && doc.data()[CloudPaths.read] != true) {
        fresh.add(doc);
      }
    }
    // First login on this phone: wait for the server, then only remember.
    if (last == null && snapshot.metadata.isFromCache) return;
    await db.insert('settings', {'key': key, 'value': '$newest'},
        conflictAlgorithm: ConflictAlgorithm.replace);

    // At most 3 pop-ups, the newest ones.
    for (final doc in fresh.take(3)) {
      await NotificationService.instance.showLocal(
        id: doc.id.hashCode & 0x7fffffff,
        title: '${doc.data()[CloudPaths.title] ?? 'PetNet'}',
        body: '${doc.data()[CloudPaths.body] ?? ''}',
      );
    }
  }

  // The controller already clears the `notifications` table.
  @override
  Future<void> clearLocal() async {}
}