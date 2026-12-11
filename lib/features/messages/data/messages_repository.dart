import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:sqflite/sqflite.dart';

import 'models/message_models.dart';

class MessagesRepository {
  static const _conversationsTable = 'conversations';
  static const _messagesTable = 'messages';
  static const _notificationsTable = 'notifications';

  Future<List<ConversationThread>> threads() async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      _conversationsTable,
      orderBy: 'id DESC',
    );
    return rows.map(ConversationThread.fromMap).toList();
  }

  Future<List<ChatMessage>> messages(String threadId) async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      _messagesTable,
      where: 'conversation_id = ?',
      whereArgs: [threadId],
      orderBy: 'id ASC',
    );
    return rows.map(ChatMessage.fromMap).toList();
  }

  Future<ReturnResult> send(
    String threadId,
    String text, {
    String? recipientName,
    String? avatar,
  }) async {
    final trimmedThreadId = threadId.trim();
    if (trimmedThreadId.isEmpty) {
      return const ReturnResult.fail('Invalid conversation.');
    }

    final trimmedText = text.trim();
    if (trimmedText.isEmpty) {
      return const ReturnResult.fail('Please enter a message.');
    }

    final now = DateTime.now();
    final timeLabel =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    try {
      final db = await DbHelper.instance.database;
      await db.transaction((txn) async {
        await txn.insert(_messagesTable, {
          'conversation_id': trimmedThreadId,
          'text': trimmedText,
          'is_mine': 1,
          'time': timeLabel,
        });

        final updated = await txn.update(
          _conversationsTable,
          {
            'last_message': trimmedText,
            'time': timeLabel,
            'unread': 0,
          },
          where: 'id = ?',
          whereArgs: [trimmedThreadId],
        );

        if (updated == 0) {
          await txn.insert(
            _conversationsTable,
            {
              'id': trimmedThreadId,
              'name': (recipientName != null && recipientName.trim().isNotEmpty)
                  ? recipientName.trim()
                  : 'Conversation',
              'avatar': (avatar != null && avatar.trim().isNotEmpty)
                  ? avatar.trim()
                  : 'assets/images/profile.png',
              'last_message': trimmedText,
              'time': timeLabel,
              'unread': 0,
            },
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        }
      });
      return const ReturnResult.ok('Message sent');
    } catch (_) {
      return const ReturnResult.fail('Could not send message.');
    }
  }

  Future<List<AppNotification>> notifications() async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(_notificationsTable);
    return rows.map(AppNotification.fromMap).toList();
  }

  Future<ConversationThread> findOrBuildThread(
    String name, {
    String avatar = 'assets/images/profile.png',
  }) async {
    final trimmedName = name.trim();
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      _conversationsTable,
      where: 'LOWER(name) = ?',
      whereArgs: [trimmedName.toLowerCase()],
      limit: 1,
    );
    if (rows.isNotEmpty) {
      return ConversationThread.fromMap(rows.first);
    }
    final slug = trimmedName
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return ConversationThread(
      id: 'thread_${slug.isEmpty ? 'chat' : slug}',
      name: trimmedName.isEmpty ? 'Conversation' : trimmedName,
      avatar: avatar,
      lastMessage: '',
      time: 'Today',
      unread: false,
    );
  }
}
