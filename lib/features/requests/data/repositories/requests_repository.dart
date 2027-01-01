import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/messages/data/notifications_repository.dart';
import 'package:petnet_mobdev_project/features/requests/data/request_rules.dart';
import 'package:sqflite/sqflite.dart';

import '../models/request_item.dart';

class RequestsRepository {
  static const statuses = ['pending', 'accepted', 'declined'];
  static const types = ['Adoption', 'Foster'];
  static const _wait = Duration(seconds: 15);

  CollectionReference<Map<String, dynamic>> get _cloud =>
      FirebaseFirestore.instance.collection(CloudPaths.requests);

  Future<List<RequestItem>> received() async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      'requests',
      where: 'direction = ? AND status = ?',
      whereArgs: ['received', 'pending'],
      orderBy: 'created_at ASC',
    );
    return rows.map(RequestItem.fromMap).toList();
  }

  Future<List<RequestItem>> sent() async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      'requests',
      where: 'direction = ? AND status != ?',
      whereArgs: ['sent', 'cancelled'],
      orderBy: 'created_at DESC',
    );
    return rows.map(RequestItem.fromMap).toList();
  }

  Future<ReturnResult> setStatus(String id, String status) async {
    if (!statuses.contains(status)) {
      return const ReturnResult.fail('Unknown status');
    }
    try {
      final db = await DbHelper.instance.database;
      final rows = await db.query('requests', where: 'id = ?', whereArgs: [id]);
      if (rows.isEmpty) return const ReturnResult.fail('Request not found');
      if (!canChangeRequestStatus('${rows.first['status']}', status)) {
        return const ReturnResult.fail('Could not update the request');
      }
      // Local demo rows have no requester_id and exist on this phone only.
      if (rows.first['requester_id'] != null) {
        await _cloud.doc(id).update({
          CloudPaths.status: status,
          CloudPaths.updatedAt: FieldValue.serverTimestamp(),
        }).timeout(_wait);
      }
      await db.update('requests', {'status': status},
          where: 'id = ?', whereArgs: [id]);
      final requesterId = rows.first['requester_id'] as String?;
      if (requesterId != null && status != 'pending') {
        final animalName = rows.first['animal_name'];
        unawaited(NotificationsRepository().notify(
          toUid: requesterId,
          kind: 'answer',
          title: 'Request $status',
          body: 'Your request for $animalName was $status',
          animalId: rows.first['animal_id'] as String?,
        ));
      }
      return ReturnResult.ok(
        status == 'accepted'
            ? 'Accepted'
            : status == 'declined'
                ? 'Declined'
                : '',
      );
    } catch (_) {
      return const ReturnResult.fail('Could not update the request');
    }
  }

  /// Writes requests/{id} first, then the local row.
  Future<ReturnResult> addSent(RequestItem request) async {
    if (request.animalName.trim().isEmpty) {
      return const ReturnResult.fail('Missing animal');
    }
    if (!types.contains(request.type)) {
      return const ReturnResult.fail('Choose Adopt or Foster');
    }
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      return const ReturnResult.fail('Please sign in to send a request');
    }
    try {
      final db = await DbHelper.instance.database;
      final animals = await db.query('animals',
          where: 'id = ?', whereArgs: [request.animalId], limit: 1);
      final animal = animals.isEmpty ? null : animals.first;
      final ownerId = animal?['owner_id'] as String?;
      if (ownerId == null || ownerId.isEmpty) {
        return const ReturnResult.fail('This animal has no owner account');
      }
      if (ownerId == uid) {
        return const ReturnResult.fail('This is your own animal');
      }
      final ownerName =
          (animal?['owner_name'] as String?) ?? request.requesterName;

      final users = await db.query('users',
          where: 'id = ?', whereArgs: [uid], limit: 1);
      if (users.isEmpty) return const ReturnResult.fail('Profile not found');
      final me = users.first;
      final orgName = (me['org_name'] as String?) ?? '';
      final myName = me['role'] == 'shelter' && orgName.isNotEmpty
          ? orgName
          : me['name'] as String;

      // One pending request per adopter per animal. Ask the cloud, because the
      // local list may not be downloaded yet.
      final mine = await _cloud
          .where(CloudPaths.requesterId, isEqualTo: uid)
          .where(CloudPaths.animalId, isEqualTo: request.animalId)
          .get()
          .timeout(_wait);
      if (mine.docs.any((d) => d.data()[CloudPaths.status] == 'pending')) {
        return ReturnResult.fail(
            'You already have a pending request for ${request.animalName}');
      }

      final doc = _cloud.doc();
      await doc.set({
        CloudPaths.animalId: request.animalId,
        CloudPaths.animalName: request.animalName,
        CloudPaths.ownerId: ownerId,
        CloudPaths.ownerName: ownerName,
        CloudPaths.requesterId: uid,
        CloudPaths.requesterName: myName,
        CloudPaths.type: request.type,
        CloudPaths.message: request.message,
        CloudPaths.status: 'pending',
        CloudPaths.createdAt: FieldValue.serverTimestamp(),
        CloudPaths.updatedAt: FieldValue.serverTimestamp(),
      }).timeout(_wait);

      await db.insert(
        'requests',
        {
          ...request.toMap(),
          'id': doc.id,
          'requester_name': ownerName,
          'owner_id': ownerId,
          'requester_id': uid,
          'created_at': '${DateTime.now().millisecondsSinceEpoch}',
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      unawaited(NotificationsRepository().notify(
        toUid: ownerId,
        kind: 'request',
        title: 'New ${request.type.toLowerCase()} request',
        body: '$myName sent a request for ${request.animalName}',
        animalId: request.animalId,
      ));
      return const ReturnResult.ok('Request sent');
    } catch (e) {
      return ReturnResult.fail('Could not send the request: $e');
    }
  }
}