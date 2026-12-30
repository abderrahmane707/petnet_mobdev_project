import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';

enum ReportResult { sent, queued, signedOut, failed }

class ReportsRepository {
  /// Writes reports/{id}. Only the admin can read it (console).
  Future<ReportResult> send({
    required String animalId,
    required String reason,
    required String details,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return ReportResult.signedOut;
    try {
      await FirebaseFirestore.instance.collection(CloudPaths.reports).add({
        CloudPaths.reporterId: uid,
        CloudPaths.animalId: animalId,
        CloudPaths.reason: reason,
        CloudPaths.details: details.trim(),
        CloudPaths.createdAt: FieldValue.serverTimestamp(),
      }).timeout(const Duration(seconds: 15));
      return ReportResult.sent;
    } on TimeoutException {
      // Offline: Firestore keeps the write and sends it later.
      return ReportResult.queued;
    } catch (_) {
      return ReportResult.failed;
    }
  }
}
