class ConversationThread {
  final String id;
  final String name;
  final String avatar;
  final String lastMessage;
  final String time;
  final bool unread;

  const ConversationThread({
    required this.id,
    required this.name,
    required this.avatar,
    required this.lastMessage,
    required this.time,
    required this.unread,
  });

  factory ConversationThread.fromMap(Map<String, Object?> map) {
    return ConversationThread(
      id: (map['id'] as String?) ?? '',
      name: (map['name'] as String?) ?? '',
      avatar: (map['avatar'] as String?) ?? 'assets/images/profile.png',
      lastMessage: (map['last_message'] as String?) ?? '',
      time: (map['time'] as String?) ?? '',
      unread: ((map['unread'] as num?)?.toInt() ?? 0) == 1,
    );
  }
}

class ChatMessage {
  final int? id;
  final String conversationId;
  final String text;
  final bool isMine;
  final String time;

  const ChatMessage({
    this.id,
    required this.conversationId,
    required this.text,
    required this.isMine,
    required this.time,
  });

  factory ChatMessage.fromMap(Map<String, Object?> map) {
    return ChatMessage(
      id: (map['id'] as num?)?.toInt(),
      conversationId: (map['conversation_id'] as String?) ?? '',
      text: (map['text'] as String?) ?? '',
      isMine: ((map['is_mine'] as num?)?.toInt() ?? 0) == 1,
      time: (map['time'] as String?) ?? '',
    );
  }
}

enum NotificationKind { request, message, listing, adopted }

class AppNotification {
  final String id;
  final NotificationKind kind;
  final String title;
  final String subtitle;
  final String time;
  final bool unread;
  final String? animalId;
  final bool isToday;

  const AppNotification({
    required this.id,
    required this.kind,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.unread,
    this.animalId,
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
      isToday: ((map['is_today'] as num?)?.toInt() ?? 1) == 1,
    );
  }

  static NotificationKind _kindFromString(String? raw) {
    switch (raw?.trim().toLowerCase()) {
      case 'message':
        return NotificationKind.message;
      case 'listing':
        return NotificationKind.listing;
      case 'adopted':
        return NotificationKind.adopted;
      case 'request':
      default:
        return NotificationKind.request;
    }
  }
}
