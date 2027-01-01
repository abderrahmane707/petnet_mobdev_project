import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';

void main() {
  test('a message notification is mapped from a database row', () {
    final n = AppNotification.fromMap({
      'id': 'n1',
      'kind': 'message',
      'title': 'New message',
      'subtitle': 'Hello',
      'unread': 1,
      'conversation_id': 'a_b',
    });
    expect(n.kind, NotificationKind.message);
    expect(n.title, 'New message');
    expect(n.subtitle, 'Hello');
    expect(n.unread, isTrue);
    expect(n.conversationId, 'a_b');
  });
}
