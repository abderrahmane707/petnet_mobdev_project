import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/features/messages/data/conversations_repository.dart';
import 'package:petnet_mobdev_project/features/messages/data/messages_mapping.dart';

void main() {
  group('conversationRowFromCloud', () {
    test('picks the right peer, name, and unread count for each participant', () {
      final ts = Timestamp.fromMillisecondsSinceEpoch(
        DateTime(2026, 12, 27, 10, 30).millisecondsSinceEpoch,
      );
      final data = <String, dynamic>{
        CloudPaths.participants: ['alice', 'bob'],
        CloudPaths.names: {'alice': 'Alice', 'bob': 'Bob'},
        CloudPaths.lastMessage: 'Hello there',
        CloudPaths.lastAt: ts,
        CloudPaths.unread: {'alice': 3, 'bob': 0},
      };

      final forAlice = conversationRowFromCloud('alice_bob', data, 'alice');
      expect(forAlice['id'], 'alice_bob');
      expect(forAlice['peer_id'], 'bob');
      expect(forAlice['name'], 'Bob');
      expect(forAlice['avatar'], '');
      expect(forAlice['last_message'], 'Hello there');
      expect(forAlice['last_at'], ts.millisecondsSinceEpoch);
      expect(forAlice['unread'], 3);

      final forBob = conversationRowFromCloud('alice_bob', data, 'bob');
      expect(forBob['peer_id'], 'alice');
      expect(forBob['name'], 'Alice');
      expect(forBob['unread'], 0);
    });

    test('handles missing optional fields and pending null timestamp', () {
      final row = conversationRowFromCloud(
        'alice_bob',
        <String, dynamic>{
          CloudPaths.participants: ['alice', 'bob'],
        },
        'alice',
      );
      expect(row['peer_id'], 'bob');
      expect(row['name'], '');
      expect(row['avatar'], '');
      expect(row['last_message'], '');
      expect(row['last_at'], isNull);
      expect(row['time'], '');
      expect(row['unread'], 0);
    });
  });

  group('messageRowFromCloud', () {
    test('sets is_mine correctly and accepts Timestamp, int, and null time', () {
      final ts = Timestamp.fromMillisecondsSinceEpoch(
        DateTime(2026, 12, 27, 14, 5).millisecondsSinceEpoch,
      );
      final fromMe = messageRowFromCloud(
        'alice_bob',
        'm1',
        <String, dynamic>{
          CloudPaths.senderId: 'alice',
          CloudPaths.text: 'Salam',
          CloudPaths.createdAt: ts,
        },
        'alice',
      );
      expect(fromMe, isNotNull);
      expect(fromMe!['conversation_id'], 'alice_bob');
      expect(fromMe['remote_id'], 'm1');
      expect(fromMe['sender_id'], 'alice');
      expect(fromMe['is_mine'], 1);
      expect(fromMe['created_at'], ts.millisecondsSinceEpoch);
      expect(fromMe['time'], isNotEmpty);

      final intMs = DateTime(2026, 12, 25, 9, 15).millisecondsSinceEpoch;
      final fromPeer = messageRowFromCloud(
        'alice_bob',
        'm2',
        <String, dynamic>{
          CloudPaths.senderId: 'bob',
          CloudPaths.text: 'Hi!',
          CloudPaths.createdAt: intMs,
        },
        'alice',
      );
      expect(fromPeer, isNotNull);
      expect(fromPeer!['is_mine'], 0);
      expect(fromPeer['created_at'], intMs);

      final pending = messageRowFromCloud(
        'alice_bob',
        'm3',
        <String, dynamic>{
          CloudPaths.senderId: 'alice',
          CloudPaths.text: 'Pending',
          CloudPaths.createdAt: null,
        },
        'alice',
      );
      expect(pending, isNotNull);
      expect(pending!['created_at'], isNull);
      expect(pending['time'], '');
    });

    test('returns null when senderId or text is missing', () {
      expect(
        messageRowFromCloud(
          'alice_bob',
          'm4',
          <String, dynamic>{CloudPaths.senderId: 'alice'},
          'alice',
        ),
        isNull,
      );
      expect(
        messageRowFromCloud(
          'alice_bob',
          'm5',
          <String, dynamic>{CloudPaths.text: 'Hello'},
          'alice',
        ),
        isNull,
      );
      expect(
        messageRowFromCloud(
          'alice_bob',
          'm6',
          <String, dynamic>{CloudPaths.senderId: 'alice', CloudPaths.text: ''},
          'alice',
        ),
        isNull,
      );
    });
  });

  group('timeLabel', () {
    test('formats HH:mm for today and dd/MM for another day', () {
      final now = DateTime(2026, 12, 27, 15, 0);
      expect(timeLabel(DateTime(2026, 12, 27, 8, 5), now: now), '08:05');
      expect(timeLabel(DateTime(2026, 12, 26, 23, 59), now: now), '26/12');
      expect(timeLabel(DateTime(2026, 1, 3, 12, 0), now: now), '03/01');
    });
  });

  group('ConversationsRepository.peerUidOf', () {
    test('returns peer uid for valid and reversed ids', () {
      expect(ConversationsRepository.peerUidOf('alice_bob', 'alice'), 'bob');
      expect(ConversationsRepository.peerUidOf('alice_bob', 'bob'), 'alice');
    });

    test('returns null for malformed, self, or non-participant ids', () {
      expect(ConversationsRepository.peerUidOf('alicebob', 'alice'), isNull);
      expect(ConversationsRepository.peerUidOf('a_b_c', 'a'), isNull);
      expect(ConversationsRepository.peerUidOf('alice_bob', 'carol'), isNull);
      expect(ConversationsRepository.peerUidOf('alice_alice', 'alice'), isNull);
      expect(ConversationsRepository.peerUidOf('_bob', 'bob'), isNull);
      expect(ConversationsRepository.peerUidOf('alice_bob', ''), isNull);
    });
  });

  group('previewText', () {
    test('returns short text trimmed unchanged', () {
      expect(previewText('  Hello friend  '), 'Hello friend');
      expect(previewText('Salam!'), 'Salam!');
    });

    test('collapses repeated whitespace and newlines', () {
      expect(previewText('Hello   \n\t  world   !'), 'Hello world !');
    });

    test('truncates long text to max with ellipsis', () {
      final long = 'a' * 100;
      final preview = previewText(long, max: 80);
      expect(preview.length, 80);
      expect(preview.endsWith('\u2026'), isTrue);

      final custom = previewText('abcdefghij', max: 5);
      expect(custom, 'abcd\u2026');
    });

    test('returns empty string for empty or whitespace-only text', () {
      expect(previewText(''), '');
      expect(previewText('   \n\t  '), '');
    });
  });
}
