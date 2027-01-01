// Protects conversation thread ordering (lastAt descending, nulls last, id
// tie-breaker) and chat message ordering (createdAt ascending, nulls last,
// id tie-breaker) used by MessagesRepository.

import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/messages/data/messages_mapping.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';

ConversationThread _thread(String id, int? lastAt) => ConversationThread(
      id: id,
      name: id,
      lastMessage: '',
      lastAt: lastAt,
      time: '',
    );

ChatMessage _msg(int? id, int? createdAt) => ChatMessage(
      id: id,
      conversationId: 'a_b',
      text: 'msg',
      isMine: true,
      createdAt: createdAt,
      time: '',
    );

void main() {
  group('compareConversationThreads', () {
    test('orders newest lastAt first with nulls last and id ascending tie-break',
        () {
      final list = [
        _thread('z_null', null),
        _thread('older', 1000),
        _thread('tie_b', 2000),
        _thread('tie_a', 2000),
        _thread('a_null', null),
        _thread('newest', 3000),
      ]..sort(compareConversationThreads);

      expect(
        list.map((t) => t.id).toList(),
        ['newest', 'tie_a', 'tie_b', 'older', 'a_null', 'z_null'],
      );
    });
  });

  group('compareChatMessages', () {
    test('orders oldest createdAt first with nulls last and id ascending tie-break',
        () {
      final list = [
        _msg(10, null),
        _msg(3, 2000),
        _msg(1, 2000),
        _msg(null, null),
        _msg(5, 1000),
        _msg(2, 3000),
        _msg(4, null),
      ]..sort(compareChatMessages);

      expect(
        list.map((m) => m.id).toList(),
        [5, 1, 3, 2, 4, 10, null],
      );
    });
  });
}
