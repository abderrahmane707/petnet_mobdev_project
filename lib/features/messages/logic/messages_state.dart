import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';

enum MessagesStatus { loading, done, error }

class MessagesState {
  final MessagesStatus status;
  final List<ConversationThread> threads;
  final List<ChatMessage> messages;
  final List<AppNotification> notifications;
  final String? activeThreadId;
  final String message;

  const MessagesState({
    this.status = MessagesStatus.loading,
    this.threads = const [],
    this.messages = const [],
    this.notifications = const [],
    this.activeThreadId,
    this.message = '',
  });

  MessagesState copyWith({
    MessagesStatus? status,
    List<ConversationThread>? threads,
    List<ChatMessage>? messages,
    List<AppNotification>? notifications,
    String? activeThreadId,
    String? message,
  }) {
    return MessagesState(
      status: status ?? this.status,
      threads: threads ?? this.threads,
      messages: messages ?? this.messages,
      notifications: notifications ?? this.notifications,
      activeThreadId: activeThreadId ?? this.activeThreadId,
      message: message ?? this.message,
    );
  }
}
