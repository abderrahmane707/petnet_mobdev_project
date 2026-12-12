import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';

enum NotificationsStatus { loading, done, error }

class NotificationsState {
  final NotificationsStatus status;
  final List<AppNotification> items;
  final String message;

  const NotificationsState({
    required this.status,
    this.items = const [],
    this.message = '',
  });

  const NotificationsState.loading() : this(status: NotificationsStatus.loading);

  int get unreadCount => items.where((n) => n.unread).length;
}