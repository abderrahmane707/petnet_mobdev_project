import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/messages/data/messages_mapping.dart';
import 'package:petnet_mobdev_project/features/messages/data/notifications_repository.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';

/// Handles Firestore conversation documents (`conversations/{id}`) and sending
/// message documents (`conversations/{id}/messages/{mid}`).
class ConversationsRepository {
  static const int maxMessageLength = 1000;

  final FirebaseAuth? _auth;
  final FirebaseFirestore? _firestore;
  final ProfileRepository? _profileRepository;
  final NotificationsRepository? _notificationsRepository;

  ConversationsRepository({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
    ProfileRepository? profileRepository,
    NotificationsRepository? notificationsRepository,
  })  : _auth = auth,
        _firestore = firestore,
        _profileRepository = profileRepository,
        _notificationsRepository = notificationsRepository;

  FirebaseAuth get _resolvedAuth => _auth ?? FirebaseAuth.instance;

  FirebaseFirestore get _resolvedFirestore =>
      _firestore ?? FirebaseFirestore.instance;

  ProfileRepository get _resolvedProfileRepository =>
      _profileRepository ??
      (GetIt.I.isRegistered<ProfileRepository>()
          ? GetIt.I<ProfileRepository>()
          : ProfileRepository());

  NotificationsRepository get _resolvedNotificationsRepository =>
      _notificationsRepository ??
      (GetIt.I.isRegistered<NotificationsRepository>()
          ? GetIt.I<NotificationsRepository>()
          : NotificationsRepository());

  /// Deterministic, symmetric conversation document id for two user ids.
  static String conversationId(String uidA, String uidB) {
    final ids = [uidA, uidB]..sort();
    return '${ids[0]}_${ids[1]}';
  }

  /// Extracts the peer user id from [conversationId] for [myUid].
  /// Returns `null` if the id is malformed or does not contain [myUid] and a
  /// distinct non-empty peer id.
  static String? peerUidOf(String conversationId, String myUid) {
    if (myUid.isEmpty) return null;
    final parts = conversationId.split('_');
    if (parts.length != 2 || parts[0].isEmpty || parts[1].isEmpty) {
      return null;
    }
    if (parts[0] == myUid && parts[1] != myUid) return parts[1];
    if (parts[1] == myUid && parts[0] != myUid) return parts[0];
    return null;
  }

  /// Resets the signed-in user's unread counter on `conversations/{conversationId}`
  /// using a nested merge set so `participants` and the peer's unread counter
  /// remain untouched.
  Future<ReturnResult> markRead(String conversationId) async {
    final myUid = _resolvedAuth.currentUser?.uid;
    if (myUid == null || myUid.isEmpty) {
      return const ReturnResult.fail('Please sign in first.');
    }
    if (peerUidOf(conversationId, myUid) == null) {
      return const ReturnResult.fail('Invalid conversation id.');
    }

    try {
      final convRef = _resolvedFirestore
          .collection(CloudPaths.conversations)
          .doc(conversationId);
      await convRef.set(
        {
          CloudPaths.unread: {
            myUid: 0,
          },
        },
        SetOptions(merge: true),
      );
      return const ReturnResult.ok('');
    } catch (e) {
      debugPrint('[conversations] markRead($conversationId) error: $e');
      return const ReturnResult.fail('Could not mark conversation as read.');
    }
  }

  /// Finds or creates `conversations/{id}` for the signed-in user and
  /// [peerUid], returning the deterministic conversation id.
  ///
  /// Returns `null` when nobody is signed in, [peerUid] is empty, or [peerUid]
  /// is the signed-in user. On read/create errors (for example offline), logs
  /// the error and still returns the deterministic id.
  Future<String?> openWith(String peerUid, String peerName) async {
    final user = _resolvedAuth.currentUser;
    final myUid = user?.uid;
    final trimmedPeerUid = peerUid.trim();
    if (myUid == null ||
        myUid.isEmpty ||
        trimmedPeerUid.isEmpty ||
        trimmedPeerUid == myUid) {
      return null;
    }

    final id = conversationId(myUid, trimmedPeerUid);
    final participants = [myUid, trimmedPeerUid]..sort();
    final docRef =
        _resolvedFirestore.collection(CloudPaths.conversations).doc(id);

    try {
      final snapshot = await docRef.get();
      if (snapshot.exists) {
        return id;
      }

      final myName = await _resolveMyDisplayName(user);
      await docRef.set({
        CloudPaths.participants: participants,
        CloudPaths.names: {
          myUid: myName,
          trimmedPeerUid: peerName.trim(),
        },
        CloudPaths.lastMessage: '',
        CloudPaths.lastAt: FieldValue.serverTimestamp(),
        CloudPaths.unread: {
          myUid: 0,
          trimmedPeerUid: 0,
        },
      });
    } catch (e) {
      debugPrint('[conversations] openWith($id) error: $e');
    }

    return id;
  }

  /// Sends [text] to [conversationId] in a single Firestore [WriteBatch]:
  /// creates `conversations/{id}/messages/{autoId}` and merges metadata on
  /// `conversations/{id}`.
  Future<ReturnResult> send(String conversationId, String text) async {
    final trimmedText = text.trim();
    if (trimmedText.isEmpty) {
      return const ReturnResult.fail('Message cannot be empty.');
    }
    if (trimmedText.length > maxMessageLength) {
      return const ReturnResult.fail('Message is too long (max 1000 chars).');
    }

    final myUid = _resolvedAuth.currentUser?.uid;
    if (myUid == null || myUid.isEmpty) {
      return const ReturnResult.fail('Please sign in first.');
    }

    final peerUid = peerUidOf(conversationId, myUid);
    if (peerUid == null) {
      return const ReturnResult.fail('Not a participant in this conversation.');
    }

    final participants = [myUid, peerUid]..sort();

    try {
      final db = _resolvedFirestore;
      final convRef = db.collection(CloudPaths.conversations).doc(conversationId);
      final msgRef = convRef.collection(CloudPaths.messagesSub).doc();

      final batch = db.batch();
      batch.set(msgRef, {
        CloudPaths.senderId: myUid,
        CloudPaths.text: trimmedText,
        CloudPaths.createdAt: FieldValue.serverTimestamp(),
      });
      // Nested map under CloudPaths.unread so SetOptions(merge: true) updates
      // individual unread counters instead of creating literal dotted keys.
      batch.set(
        convRef,
        {
          CloudPaths.participants: participants,
          CloudPaths.lastMessage: trimmedText,
          CloudPaths.lastAt: FieldValue.serverTimestamp(),
          CloudPaths.unread: {
            peerUid: FieldValue.increment(1),
            myUid: 0,
          },
        },
        SetOptions(merge: true),
      );
      await batch.commit();
      final currentUser = _resolvedAuth.currentUser;
      unawaited(
        _notifyMessageReceiver(
          user: currentUser,
          peerUid: peerUid,
          conversationId: conversationId,
          text: trimmedText,
        ),
      );
      return const ReturnResult.ok('');
    } catch (e) {
      debugPrint('[conversations] send($conversationId) error: $e');
      return const ReturnResult.fail('Could not send message.');
    }
  }

  /// Sends a `'message'` notification to [peerUid] without blocking or failing
  /// [send]. Stores [conversationId] in `animalId` because
  /// `NotificationsRepository.notify` has no separate target field.
  Future<void> _notifyMessageReceiver({
    required User? user,
    required String peerUid,
    required String conversationId,
    required String text,
  }) async {
    try {
      final myName = await _resolveMyDisplayName(user);
      final title = myName.isNotEmpty ? myName : 'PetNet';
      await _resolvedNotificationsRepository.notify(
        toUid: peerUid,
        kind: 'message',
        title: title,
        body: previewText(text),
        // NotificationsRepository.notify has no dedicated conversation field,
        // so the conversation id is carried in animalId for kind 'message'.
        animalId: conversationId,
      );
    } catch (e) {
      debugPrint('[conversations] notify($conversationId) error: $e');
    }
  }

  Future<String> _resolveMyDisplayName(User? user) async {
    try {
      final profile = await _resolvedProfileRepository.current();
      final profileName = profile?.name.trim() ?? '';
      if (profileName.isNotEmpty) return profileName;
    } catch (e) {
      debugPrint('[conversations] could not read current profile name: $e');
    }
    return user?.displayName?.trim() ?? '';
  }
}
