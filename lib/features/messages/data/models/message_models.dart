class ConversationThread {
  final String id;
  final String peerId;
  final String name;
  final String avatar;
  final String lastMessage;
  final int? lastAt;
  final String time;
  final int unread;

  const ConversationThread({
    required this.id,
    this.peerId = '',
    required this.name,
    this.avatar = '',
    required this.lastMessage,
    this.lastAt,
    required this.time,
    this.unread = 0,
  });

  bool get hasUnread => unread > 0;

  ConversationThread copyWith({
    String? peerId,
    String? name,
    String? avatar,
    String? lastMessage,
    int? lastAt,
    String? time,
    int? unread,
  }) {
    return ConversationThread(
      id: id,
      peerId: peerId ?? this.peerId,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      lastMessage: lastMessage ?? this.lastMessage,
      lastAt: lastAt ?? this.lastAt,
      time: time ?? this.time,
      unread: unread ?? this.unread,
    );
  }

  factory ConversationThread.fromMap(Map<String, Object?> map) {
    final rawUnread = map['unread'];
    final unreadCount = rawUnread is num
        ? rawUnread.toInt()
        : (rawUnread is String ? int.tryParse(rawUnread) ?? 0 : 0);

    return ConversationThread(
      id: (map['id'] as String?) ?? '',
      peerId: (map['peer_id'] as String?) ?? '',
      name: (map['name'] as String?) ?? '',
      avatar: (map['avatar'] as String?) ?? '',
      lastMessage: (map['last_message'] as String?) ?? '',
      lastAt: _asOptionalInt(map['last_at']),
      time: (map['time'] as String?) ?? '',
      unread: unreadCount < 0 ? 0 : unreadCount,
    );
  }
}

class ChatMessage {
  final int? id;
  final String? remoteId;
  final String? senderId;
  final String conversationId;
  final String text;
  final bool isMine;
  final int? createdAt;
  final String time;

  const ChatMessage({
    this.id,
    this.remoteId,
    this.senderId,
    required this.conversationId,
    required this.text,
    required this.isMine,
    this.createdAt,
    required this.time,
  });

  factory ChatMessage.fromMap(Map<String, Object?> map) {
    return ChatMessage(
      id: (map['id'] as num?)?.toInt(),
      remoteId: map['remote_id'] as String?,
      senderId: map['sender_id'] as String?,
      conversationId: (map['conversation_id'] as String?) ?? '',
      text: (map['text'] as String?) ?? '',
      isMine: ((map['is_mine'] as num?)?.toInt() ?? 0) == 1,
      createdAt: _asOptionalInt(map['created_at']),
      time: (map['time'] as String?) ?? '',
    );
  }
}

int? _asOptionalInt(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

enum NotificationKind { request, message, listing, adopted, plan }

class AppNotification {
  final String id;
  final NotificationKind kind;
  final String title;
  final String subtitle;
  final String time;
  final bool unread;
  final String? animalId;
  final String? conversationId;
  final bool isToday;

  const AppNotification({
    required this.id,
    required this.kind,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.unread,
    this.animalId,
    this.conversationId,
    this.isToday = true,
  });

  factory AppNotification.fromMap(Map<String, Object?> map) {
    return AppNotification(
      id: (map['id'] as String?) ?? '',
      kind: _kindFromString(map['kind'] as String?),
      title: (map['title'] as String?) ?? '',
      subtitle: (map['subtitle'] as String?) ?? '',
      time: (map['time'] as String?) ?? '',
      unread: ((map['unread'] as num?)?.toInt() ?? 0) == 1,
      animalId: map['animal_id'] as String?,
      conversationId: map['conversation_id'] as String?,
      isToday: ((map['is_today'] as num?)?.toInt() ?? 1) == 1,
    );
  }

  static NotificationKind _kindFromString(String? raw) {
    switch (raw?.trim().toLowerCase()) {
      case 'message':
        return NotificationKind.message;
      case 'listing':
        return NotificationKind.listing;
      case 'plan':
        return NotificationKind.plan;
      case 'adopted':
        return NotificationKind.adopted;
      case 'request':
      default:
        return NotificationKind.request;
    }
  }
}
