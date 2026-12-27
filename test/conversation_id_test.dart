import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/messages/data/conversations_repository.dart';

void main() {
  group('ConversationsRepository.conversationId', () {
    test('is symmetric regardless of argument order', () {
      expect(
        ConversationsRepository.conversationId('alice', 'bob'),
        ConversationsRepository.conversationId('bob', 'alice'),
      );
      expect(
        ConversationsRepository.conversationId('uid_2', 'uid_10'),
        ConversationsRepository.conversationId('uid_10', 'uid_2'),
      );
    });

    test('is stable and sorted alphabetically with underscore separator', () {
      expect(
        ConversationsRepository.conversationId('zeta', 'alpha'),
        'alpha_zeta',
      );
      expect(
        ConversationsRepository.conversationId('alpha', 'zeta'),
        'alpha_zeta',
      );
    });

    test('produces different ids for different pairs', () {
      final ab = ConversationsRepository.conversationId('alice', 'bob');
      final ac = ConversationsRepository.conversationId('alice', 'carol');
      final bc = ConversationsRepository.conversationId('bob', 'carol');

      expect(ab, isNot(ac));
      expect(ab, isNot(bc));
      expect(ac, isNot(bc));
    });
  });
}
