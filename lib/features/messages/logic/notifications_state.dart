import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';

import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';

enum NotificationsStatus {
  loading,
  done,
  error,
}

class NotificationsState {
  final NotificationsStatus status;

  // Always a non-nullable, strongly typed list.
  final List<AppNotification> items;

  final String message;

  const NotificationsState({
    required this.status,
    this.items = const <AppNotification>[],
    this.message = '',
  });

  const NotificationsState.loading({
    List<AppNotification> items = const <AppNotification>[],
  }) : this(
          status: NotificationsStatus.loading,
          items: items,
        );

  const NotificationsState.done({
    required List<AppNotification> items,
  }) : this(
          status: NotificationsStatus.done,
          items: items,
        );

  const NotificationsState.error({
    required String message,
    List<AppNotification> items = const <AppNotification>[],
  }) : this(
          status: NotificationsStatus.error,
          items: items,
          message: message,
        );

  int get unreadCount {
    return items.where((notification) => notification.unread).length;
  }

  bool get isLoading => status == NotificationsStatus.loading;

  bool get hasError => status == NotificationsStatus.error;

  bool get isEmpty => items.isEmpty;
}
