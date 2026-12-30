import 'package:path/path.dart';
import 'package:petnet_mobdev_project/core/database/seed_data.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._();
  static final DbHelper instance = DbHelper._();

  static const String _dbName = 'petnet.db';
  static const int _dbVersion = 3;

  static const List<String> tables = [
    'users',
    'animals',
    'saved_animals',
    'requests',
    'conversations',
    'messages',
    'notifications',
    'settings',
    'organizations',
    'sync_state',
  ];

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);
    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  /// A clean install builds the v1 tables, then runs the same migration as an
  /// upgraded phone, so the two schemas cannot drift apart.
  Future<void> _onCreate(Database db, int version) async {
    await _createV1Tables(db);
    await _onUpgrade(db, 1, version);
    await _seed(db);
  }

  Future<void> _createV1Tables(Database db) async {
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        email TEXT,
        phone TEXT,
        wilaya TEXT,
        role TEXT,
        org_name TEXT,
        about TEXT,
        avatar TEXT
      )
    ''');

    await db.execute('''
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
        is_urgent INTEGER DEFAULT 0,
        condition TEXT,
        image TEXT,
        shelter_name TEXT,
        location TEXT,
        waiting_days INTEGER DEFAULT 0,
        health TEXT,
        temperament TEXT,
        story TEXT,
        owner_id TEXT,
        created_at INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE saved_animals (
        animal_id TEXT PRIMARY KEY
      )
    ''');

    await db.execute('''
      CREATE TABLE requests (
        id TEXT PRIMARY KEY,
        animal_id TEXT,
        animal_name TEXT,
        requester_name TEXT,
        type TEXT,
        status TEXT,
        message TEXT,
        direction TEXT,
        date TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE conversations (
        id TEXT PRIMARY KEY,
        name TEXT,
        avatar TEXT,
        last_message TEXT,
        time TEXT,
        unread INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE messages (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        conversation_id TEXT NOT NULL,
        text TEXT,
        is_mine INTEGER DEFAULT 0,
        time TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE notifications (
        id TEXT PRIMARY KEY,
        kind TEXT,
        title TEXT,
        subtitle TEXT,
        time TEXT,
        unread INTEGER DEFAULT 0,
        animal_id TEXT,
        conversation_id TEXT,
        is_today INTEGER DEFAULT 1
      )
    ''');

    await db.execute('''
      CREATE TABLE settings (
        key TEXT PRIMARY KEY,
        value TEXT
      )
    ''');
  }

  Future<void> _seed(Database db) async {
    final batch = db.batch();
    final seeds = <String, List<Map<String, Object?>>>{
      'users': kSeedUsers,
      'animals': kSeedAnimals,
      'saved_animals': kSeedSavedAnimals,
      'requests': kSeedRequests,
      'conversations': kSeedConversations,
      'messages': kSeedMessages,
      'notifications': kSeedNotifications,
      'settings': kSeedSettings,
    };
    seeds.forEach((table, rows) {
      for (final row in rows) {
        batch.insert(table, row);
      }
    });
    await batch.commit(noResult: true);
  }

  /// Used by the dev screens: deletes the database and creates it again.
  Future<void> reset() async {
    await _db?.close();
    _db = null;
    await deleteDatabase(join(await getDatabasesPath(), _dbName));
    await database;
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // 1. animals: sync & thumbnail columns + photo_count (requested by A)
      await _addColumnIfMissing(db, 'animals', 'owner_name', 'TEXT');
      await _addColumnIfMissing(db, 'animals', 'updated_at', 'TEXT');
      await _addColumnIfMissing(db, 'animals', 'cover_state', 'TEXT');
      await _addColumnIfMissing(db, 'animals', 'thumb', 'BLOB');
      await _addColumnIfMissing(
        db,
        'animals',
        'photo_count',
        'INTEGER DEFAULT 0',
      );
      await _addColumnIfMissing(db, 'animals', 'wilaya', 'TEXT');

      // 2. requests
      await _addColumnIfMissing(db, 'requests', 'owner_id', 'TEXT');
      await _addColumnIfMissing(db, 'requests', 'requester_id', 'TEXT');
      await _addColumnIfMissing(db, 'requests', 'created_at', 'TEXT');

      // 3. conversations
      await _addColumnIfMissing(db, 'conversations', 'peer_id', 'TEXT');
      await _addColumnIfMissing(db, 'conversations', 'last_at', 'TEXT');

      // 4. messages
      await _addColumnIfMissing(db, 'messages', 'remote_id', 'TEXT');
      await _addColumnIfMissing(db, 'messages', 'sender_id', 'TEXT');
      await _addColumnIfMissing(db, 'messages', 'created_at', 'TEXT');

      // 5. notifications
      await _addColumnIfMissing(db, 'notifications', 'remote_id', 'TEXT');
      await _addColumnIfMissing(db, 'notifications', 'created_at', 'TEXT');

      // 6. New v2 tables
      await db.execute('''
        CREATE TABLE IF NOT EXISTS organizations (
          id TEXT PRIMARY KEY,
          name TEXT NOT NULL,
          type TEXT NOT NULL,
          wilaya TEXT,
          phone TEXT,
          verified INTEGER DEFAULT 0,
          owner_uid TEXT
        )
      ''');

      await db.execute('''
        CREATE TABLE IF NOT EXISTS sync_state (
          key TEXT PRIMARY KEY,
          value TEXT
        )
      ''');
    }

    if (oldVersion < 3) {
      await _addColumnIfMissing(db, 'notifications', 'conversation_id', 'TEXT');
    }
  }

  /// Safely adds a column only if it does not already exist in the table.
  Future<void> _addColumnIfMissing(
    Database db,
    String table,
    String column,
    String typeDef,
  ) async {
    final result = await db.rawQuery('PRAGMA table_info($table)');
    final exists = result.any((row) => row['name'] == column);
    if (!exists) {
      await db.execute('ALTER TABLE $table ADD COLUMN $column $typeDef');
    }
  }
}