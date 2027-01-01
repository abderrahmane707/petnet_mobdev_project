import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';

/// Formats [when] as a short chat timestamp label relative to [now]:
/// - `HH:mm` when [when] is on the same local calendar day as [now].
/// - `dd/MM` otherwise.
String timeLabel(DateTime when, {DateTime? now}) {
  final reference = now ?? DateTime.now();
  String two(int n) => n.toString().padLeft(2, '0');
  final sameDay = when.year == reference.year &&
      when.month == reference.month &&
      when.day == reference.day;
  if (sameDay) {
    return '${two(when.hour)}:${two(when.minute)}';
  }
  return '${two(when.day)}/${two(when.month)}';
}

/// Maps a Firestore `conversations/{id}` document into a local SQLite
/// `conversations` table row for [myUid].
Map<String, Object?> conversationRowFromCloud(
  String id,
  Map<String, dynamic> data,
  String myUid,
) {
  String peerUid = '';
  final rawParticipants = data[CloudPaths.participants];
  if (rawParticipants is List) {
    for (final entry in rawParticipants) {
      if (entry is String && entry.isNotEmpty && entry != myUid) {
        peerUid = entry;
        break;
      }
    }
  }

  String name = '';
  final rawNames = data[CloudPaths.names];
  if (rawNames is Map && peerUid.isNotEmpty) {
    final peerName = rawNames[peerUid];
    if (peerName is String) {
      name = peerName;
    }
  }

  final rawLastMessage = data[CloudPaths.lastMessage];
  final lastMessage = rawLastMessage is String ? rawLastMessage : '';

  final lastAt = _asMillis(data[CloudPaths.lastAt]);
  final time = lastAt == null
      ? ''
      : timeLabel(DateTime.fromMillisecondsSinceEpoch(lastAt));

  int unread = 0;
  final rawUnread = data[CloudPaths.unread];
  if (rawUnread is Map) {
    final value = rawUnread[myUid];
    if (value is num) {
      unread = value.toInt();
    } else if (value is String) {
      unread = int.tryParse(value) ?? 0;
    }
    if (unread < 0) unread = 0;
  }

  return {
    'id': id,
    'peer_id': peerUid,
    'name': name,
    'avatar': '',
    'last_message': lastMessage,
    'last_at': lastAt,
    'time': time,
    'unread': unread,
  };
}

/// Maps a Firestore `conversations/{conversationId}/messages/{remoteId}`
/// document into a local SQLite `messages` table row for [myUid].
///
/// Returns `null` when `senderId` or `text` is missing.
Map<String, Object?>? messageRowFromCloud(
  String conversationId,
  String remoteId,
  Map<String, dynamic> data,
  String myUid,
) {
  final senderId = data[CloudPaths.senderId];
  final text = data[CloudPaths.text];
  if (senderId is! String || senderId.trim().isEmpty) return null;
  if (text is! String || text.isEmpty) return null;

  final createdAt = _asMillis(data[CloudPaths.createdAt]);
  final time = createdAt == null
      ? ''
      : timeLabel(DateTime.fromMillisecondsSinceEpoch(createdAt));

  return {
    'conversation_id': conversationId,
    'remote_id': remoteId,
    'sender_id': senderId,
    'text': text,
    'is_mine': senderId == myUid ? 1 : 0,
    'created_at': createdAt,
    'time': time,
  };
}

int? _asMillis(Object? value) {
  if (value is Timestamp) return value.millisecondsSinceEpoch;
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

/// Returns a single-line preview of [text]: trims, collapses whitespace, and
/// truncates to [max] characters with a trailing ellipsis (`...` / `…`).
String previewText(String text, {int max = 80}) {
  final collapsed = text.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (collapsed.isEmpty || max <= 0) return '';
  if (collapsed.length <= max) return collapsed;
  if (max == 1) return '\u2026';
  return '${collapsed.substring(0, max - 1)}\u2026';
}

/// Orders conversation threads by `lastAt` descending with `null` values last
/// and `id` ascending as tie-breaker.
int compareConversationThreads(ConversationThread a, ConversationThread b) {
  final aTime = a.lastAt;
  final bTime = b.lastAt;
  if (aTime == null && bTime != null) return 1;
  if (aTime != null && bTime == null) return -1;
  if (aTime != null && bTime != null) {
    final cmp = bTime.compareTo(aTime);
    if (cmp != 0) return cmp;
  }
  return a.id.compareTo(b.id);
}

/// Orders chat messages by `createdAt` ascending with `null` values last and
/// `id` ascending as tie-breaker (null ids last).
int compareChatMessages(ChatMessage a, ChatMessage b) {
  final aTime = a.createdAt;
  final bTime = b.createdAt;
  if (aTime == null && bTime != null) return 1;
  if (aTime != null && bTime == null) return -1;
  if (aTime != null && bTime != null) {
    final cmp = aTime.compareTo(bTime);
    if (cmp != 0) return cmp;
  }
  final aId = a.id;
  final bId = b.id;
  if (aId == null && bId != null) return 1;
  if (aId != null && bId == null) return -1;
  if (aId != null && bId != null) {
    return aId.compareTo(bId);
  }
  return 0;
}
