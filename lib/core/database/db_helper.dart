import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._();
  static final DbHelper instance = DbHelper._();

  static const String _dbName = 'petnet.db';
  static const int _dbVersion = 2;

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

  Future<void> _onCreate(Database db, int version) async {
    // 1. animals (v2 schema)
    await db.execute('''
      CREATE TABLE IF NOT EXISTS animals (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        species TEXT NOT NULL,
        breed TEXT,
        age TEXT,
        gender TEXT,
        wilaya TEXT,
        location TEXT,
        description TEXT,
        status TEXT NOT NULL DEFAULT 'available',
        owner_id TEXT,
        owner_name TEXT,
        image_path TEXT,
        thumb BLOB,
        cover_state TEXT,
        photo_count INTEGER DEFAULT 0,
        created_at TEXT,
        updated_at TEXT
      )
    ''');

    // 2. saved_animals
    await db.execute('''
      CREATE TABLE IF NOT EXISTS saved_animals (
        animal_id TEXT PRIMARY KEY,
        saved_at TEXT
      )
    ''');

    // 3. requests (v2 schema)
    await db.execute('''
      CREATE TABLE IF NOT EXISTS requests (
        id TEXT PRIMARY KEY,
        animal_id TEXT NOT NULL,
        owner_id TEXT,
        requester_id TEXT,
        message TEXT,
        status TEXT NOT NULL DEFAULT 'pending',
        created_at TEXT
      )
    ''');

    // 4. conversations (v2 schema)
    await db.execute('''
      CREATE TABLE IF NOT EXISTS conversations (
        id TEXT PRIMARY KEY,
        peer_id TEXT,
        peer_name TEXT,
        last_message TEXT,
        last_at TEXT,
        unread_count INTEGER DEFAULT 0
      )
    ''');

    // 5. messages (v2 schema)
    await db.execute('''
      CREATE TABLE IF NOT EXISTS messages (
        id TEXT PRIMARY KEY,
        remote_id TEXT,
        conversation_id TEXT NOT NULL,
        sender_id TEXT,
        text TEXT,
        created_at TEXT,
        is_me INTEGER DEFAULT 0
      )
    ''');

    // 6. notifications (v2 schema)
    await db.execute('''
      CREATE TABLE IF NOT EXISTS notifications (
        id TEXT PRIMARY KEY,
        remote_id TEXT,
        title TEXT,
        body TEXT,
        type TEXT,
        is_read INTEGER DEFAULT 0,
        created_at TEXT
      )
    ''');

    // 7. organizations (new in v2)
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

    // 8. sync_state (new in v2)
    await db.execute('''
      CREATE TABLE IF NOT EXISTS sync_state (
        key TEXT PRIMARY KEY,
        value TEXT
      )
    ''');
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