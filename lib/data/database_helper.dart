import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../data/models/user.dart';
import '../data/models/progress.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'neural_quest.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT UNIQUE NOT NULL,
        display_name TEXT NOT NULL,
        total_xp INTEGER DEFAULT 0,
        current_level INTEGER DEFAULT 1,
        current_streak INTEGER DEFAULT 0,
        longest_streak INTEGER DEFAULT 0,
        last_played_date TEXT DEFAULT '',
        created_at TEXT DEFAULT ''
      )
    ''');

    await db.execute('''
      CREATE TABLE progress (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        level_id INTEGER NOT NULL,
        sub_stage INTEGER DEFAULT 0,
        stars INTEGER DEFAULT 0,
        best_score INTEGER DEFAULT 0,
        attempts INTEGER DEFAULT 0,
        completed INTEGER DEFAULT 0,
        accuracy REAL DEFAULT 0.0,
        last_attempt_date TEXT DEFAULT '',
        FOREIGN KEY (user_id) REFERENCES users(id),
        UNIQUE(user_id, level_id)
      )
    ''');

    await db.execute('''
      CREATE TABLE badges (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        badge_id TEXT NOT NULL,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        icon TEXT NOT NULL,
        earned INTEGER DEFAULT 0,
        earned_date TEXT DEFAULT '',
        FOREIGN KEY (user_id) REFERENCES users(id),
        UNIQUE(user_id, badge_id)
      )
    ''');
  }

  // ─── User CRUD ───
  Future<int> insertUser(AppUser user) async {
    final db = await database;
    return db.insert('users', user.toMap()..remove('id'));
  }

  Future<AppUser?> getUserByUsername(String username) async {
    final db = await database;
    final maps = await db.query('users', where: 'username = ?', whereArgs: [username]);
    if (maps.isEmpty) return null;
    return AppUser.fromMap(maps.first);
  }

  Future<AppUser?> getUserById(int id) async {
    final db = await database;
    final maps = await db.query('users', where: 'id = ?', whereArgs: [id]);
    if (maps.isEmpty) return null;
    return AppUser.fromMap(maps.first);
  }

  Future<int> updateUser(AppUser user) async {
    final db = await database;
    return db.update('users', user.toMap(), where: 'id = ?', whereArgs: [user.id]);
  }

  // ─── Progress CRUD ───
  Future<void> upsertProgress(LevelProgress progress) async {
    final db = await database;
    final existing = await db.query(
      'progress',
      where: 'user_id = ? AND level_id = ?',
      whereArgs: [progress.userId, progress.levelId],
    );
    if (existing.isEmpty) {
      await db.insert('progress', progress.toMap()..remove('id'));
    } else {
      await db.update(
        'progress',
        progress.toMap()..remove('id'),
        where: 'user_id = ? AND level_id = ?',
        whereArgs: [progress.userId, progress.levelId],
      );
    }
  }

  Future<LevelProgress?> getProgress(int userId, int levelId) async {
    final db = await database;
    final maps = await db.query(
      'progress',
      where: 'user_id = ? AND level_id = ?',
      whereArgs: [userId, levelId],
    );
    if (maps.isEmpty) return null;
    return LevelProgress.fromMap(maps.first);
  }

  Future<List<LevelProgress>> getAllProgress(int userId) async {
    final db = await database;
    final maps = await db.query('progress', where: 'user_id = ?', whereArgs: [userId]);
    return maps.map((m) => LevelProgress.fromMap(m)).toList();
  }

  // ─── Badges CRUD ───
  Future<void> upsertBadge(int userId, Map<String, dynamic> badge) async {
    final db = await database;
    badge['user_id'] = userId;
    final existing = await db.query(
      'badges',
      where: 'user_id = ? AND badge_id = ?',
      whereArgs: [userId, badge['badge_id']],
    );
    if (existing.isEmpty) {
      await db.insert('badges', badge);
    } else {
      await db.update(
        'badges',
        badge,
        where: 'user_id = ? AND badge_id = ?',
        whereArgs: [userId, badge['badge_id']],
      );
    }
  }

  Future<List<Map<String, dynamic>>> getBadges(int userId) async {
    final db = await database;
    return db.query('badges', where: 'user_id = ?', whereArgs: [userId]);
  }
}
