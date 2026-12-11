import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:sqflite/sqflite.dart';

import '../models/request_item.dart';

class RequestsRepository {
  static const statuses = ['pending', 'accepted', 'declined'];
  static const types = ['Adoption', 'Foster'];

  Future<List<RequestItem>> received() async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      'requests',
      where: 'direction = ? AND status = ?',
      whereArgs: ['received', 'pending'],
      orderBy: 'rowid ASC',
    );
    return rows.map(RequestItem.fromMap).toList();
  }

  Future<List<RequestItem>> sent() async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      'requests',
      where: 'direction = ?',
      whereArgs: ['sent'],
      orderBy: 'rowid DESC',
    );
    return rows.map(RequestItem.fromMap).toList();
  }

  Future<ReturnResult> setStatus(String id, String status) async {
    if (!statuses.contains(status)) {
      return const ReturnResult.fail('Unknown status');
    }
    try {
      final db = await DbHelper.instance.database;
      final changed = await db.update(
        'requests',
        {'status': status},
        where: 'id = ?',
        whereArgs: [id],
      );
      if (changed == 0) return const ReturnResult.fail('Request not found');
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

  Future<ReturnResult> addSent(RequestItem request) async {
    if (request.animalName.trim().isEmpty) {
      return const ReturnResult.fail('Missing animal');
    }
    if (request.requesterName.trim().isEmpty) {
      return const ReturnResult.fail('Missing shelter');
    }
    if (!types.contains(request.type)) {
      return const ReturnResult.fail('Choose Adopt or Foster');
    }
    try {
      final db = await DbHelper.instance.database;
      await db.insert(
        'requests',
        request.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return const ReturnResult.ok('Request sent');
    } catch (_) {
      return const ReturnResult.fail('Could not send the request');
    }
  }
}