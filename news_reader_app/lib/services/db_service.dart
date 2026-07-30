import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/article_model.dart';

class DBService {
  static Database? _database;

  // Database Connection Initializer
  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  static Future<Database> _initDB() async {
    String dbPath = await getDatabasesPath();
    String path = join(dbPath, 'news_bookmarks.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE bookmarks(
            url TEXT PRIMARY KEY,
            title TEXT,
            description TEXT,
            urlToImage TEXT,
            sourceName TEXT,
            publishedAt TEXT
          )
        ''');
      },
    );
  }

  // Article Save (Bookmark) Karna
  static Future<int> insertBookmark(ArticleModel article) async {
    final db = await database;
    return await db.insert(
      'bookmarks',
      article.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Article Remove (Unbookmark) Karna
  static Future<int> deleteBookmark(String url) async {
    final db = await database;
    return await db.delete(
      'bookmarks',
      where: 'url = ?',
      whereArgs: [url],
    );
  }

  // Saved Articles ki List Hasil Karna (Offline Reading ke liye)
  static Future<List<ArticleModel>> getBookmarks() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('bookmarks');

    return List.generate(maps.length, (i) {
      return ArticleModel.fromMap(maps[i]);
    });
  }

  // Check karna ki article pehle se bookmark hai ya nahi
  static Future<bool> isBookmarked(String url) async {
    final db = await database;
    final maps = await db.query(
      'bookmarks',
      where: 'url = ?',
      whereArgs: [url],
    );
    return maps.isNotEmpty;
  }
}