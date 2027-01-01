import 'package:petnet_mobdev_project/core/database/db_helper.dart';

import 'messages_mapping.dart';
import 'models/message_models.dart';

class MessagesRepository {
  static const _conversationsTable = 'conversations';
  static const _messagesTable = 'messages';
  static const _notificationsTable = 'notifications';

  Future<List<ConversationThread>> threads() async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      _conversationsTable,
      orderBy:
          "CASE WHEN last_at IS NULL OR last_at = '' THEN 1 ELSE 0 END ASC, "
          'CAST(last_at AS INTEGER) DESC, id ASC',
    );
    return rows.map(ConversationThread.fromMap).toList()
      ..sort(compareConversationThreads);
  }

  Future<List<ChatMessage>> messages(String threadId) async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(
      _messagesTable,
      where: 'conversation_id = ?',
      whereArgs: [threadId],
      orderBy:
          "CASE WHEN created_at IS NULL OR created_at = '' THEN 1 ELSE 0 END ASC, "
          'CAST(created_at AS INTEGER) ASC, id ASC',
    );
    return rows.map(ChatMessage.fromMap).toList()..sort(compareChatMessages);
  }

  Future<int> unreadTotal() async {
    final db = await DbHelper.instance.database;
    final rows = await db.rawQuery(
      'SELECT SUM(COALESCE(unread, 0)) AS total FROM $_conversationsTable',
    );
    if (rows.isEmpty) return 0;
    final raw = rows.first['total'];
    if (raw is num) return raw.toInt();
    if (raw is String) return int.tryParse(raw) ?? 0;
    return 0;
  }

  Future<List<AppNotification>> notifications() async {
    final db = await DbHelper.instance.database;
    final rows = await db.query(_notificationsTable);
    return rows.map(AppNotification.fromMap).toList();
  }
}
