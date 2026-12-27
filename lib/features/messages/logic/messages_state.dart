import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';

enum MessagesStatus { loading, done, error }

class MessagesState {
  static const Object _unset = Object();

  final MessagesStatus status;
  final List<ConversationThread> threads;
  final List<ChatMessage> messages;
  final List<AppNotification> notifications;
  final String? activeThreadId;
  final int unreadTotal;
  final String message;

  const MessagesState({
    this.status = MessagesStatus.loading,
    this.threads = const [],
    this.messages = const [],
    this.notifications = const [],
    this.activeThreadId,
    this.unreadTotal = 0,
    this.message = '',
  });

  MessagesState copyWith({
    MessagesStatus? status,
    List<ConversationThread>? threads,
    List<ChatMessage>? messages,
    List<AppNotification>? notifications,
    Object? activeThreadId = _unset,
    int? unreadTotal,
    String? message,
  }) {
    return MessagesState(
      status: status ?? this.status,
      threads: threads ?? this.threads,
      messages: messages ?? this.messages,
      notifications: notifications ?? this.notifications,
      activeThreadId: activeThreadId == _unset
          ? this.activeThreadId
          : activeThreadId as String?,
      unreadTotal: unreadTotal ?? this.unreadTotal,
      message: message ?? this.message,
    );
  }
}
