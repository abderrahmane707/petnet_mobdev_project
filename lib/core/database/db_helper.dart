import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import 'seed_data.dart';

class DbHelper {
  DbHelper._();

  static final DbHelper instance = DbHelper._();

  static const _fileName = 'petnet.db';
  static const _version = 1;

  static const tables = [
    'users',
    'animals',
    'saved_animals',
    'requests',
    'conversations',
    'messages',
    'notifications',
    'settings',
  ];

  Future<Database>? _opening;

  Future<Database> get database => _opening ??= _open();

  Future<Database> _open() async {
    final path = p.join(await getDatabasesPath(), _fileName);
    return openDatabase(path, version: _version, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    final batch = db.batch();

    batch.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        email TEXT,
        phone TEXT,
        wilaya TEXT,
        role TEXT NOT NULL,
        org_name TEXT,
        about TEXT,
        avatar TEXT
      )
    ''');

    batch.execute('''
      CREATE TABLE animals (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        species TEXT NOT NULL,
        breed TEXT,
        sex TEXT,
        size TEXT,
        age_label TEXT,
        distance_km REAL,
        status TEXT,
        is_urgent INTEGER NOT NULL DEFAULT 0,
        condition TEXT,
        image TEXT,
        shelter_name TEXT,
        location TEXT,
        waiting_days INTEGER,
        health TEXT,
        temperament TEXT,
        story TEXT,
        owner_id TEXT,
        created_at INTEGER
      )
    ''');

    batch.execute('''
      CREATE TABLE saved_animals (
        animal_id TEXT PRIMARY KEY
      )
    ''');

    batch.execute('''
      CREATE TABLE requests (
        id TEXT PRIMARY KEY,
        animal_id TEXT,
        animal_name TEXT,
        requester_name TEXT,
        type TEXT,
        status TEXT,
        message TEXT,
        direction TEXT NOT NULL,
        date TEXT
      )
    ''');

    batch.execute('''
      CREATE TABLE conversations (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        avatar TEXT,
        last_message TEXT,
        time TEXT,
        unread INTEGER NOT NULL DEFAULT 0
      )
    ''');

    batch.execute('''
      CREATE TABLE messages (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        conversation_id TEXT NOT NULL,
        text TEXT NOT NULL,
        is_mine INTEGER NOT NULL DEFAULT 0,
        time TEXT
      )
    ''');

    batch.execute('''
      CREATE TABLE notifications (
        id TEXT PRIMARY KEY,
        kind TEXT NOT NULL,
        title TEXT NOT NULL,
        subtitle TEXT,
        time TEXT,
        unread INTEGER NOT NULL DEFAULT 1,
        animal_id TEXT,
        is_today INTEGER NOT NULL DEFAULT 1
      )
    ''');

    batch.execute('''
      CREATE TABLE settings (
        key TEXT PRIMARY KEY,
        value TEXT
      )
    ''');

    _insertAll(batch, 'users', kSeedUsers);
    _insertAll(batch, 'animals', kSeedAnimals);
    _insertAll(batch, 'saved_animals', kSeedSavedAnimals);
    _insertAll(batch, 'requests', kSeedRequests);
    _insertAll(batch, 'conversations', kSeedConversations);
    _insertAll(batch, 'messages', kSeedMessages);
    _insertAll(batch, 'notifications', kSeedNotifications);
    _insertAll(batch, 'settings', kSeedSettings);

    await batch.commit(noResult: true);
  }

  void _insertAll(Batch batch, String table, List<Map<String, Object?>> rows) {
    for (final row in rows) {
      batch.insert(table, row);
    }
  }

  Future<void> reset() async {
    final opening = _opening;
    if (opening != null) {
      final db = await opening;
      await db.close();
    }
    _opening = null;
    final path = p.join(await getDatabasesPath(), _fileName);
    await deleteDatabase(path);
  }
}