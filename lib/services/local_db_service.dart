import 'dart:convert';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocalDbService {
  static final LocalDbService _instance = LocalDbService._internal();
  factory LocalDbService() => _instance;
  LocalDbService._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) {
      return _db!;
    }
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'health_monitor.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE users(id TEXT PRIMARY KEY, payload TEXT, updatedAt INTEGER)',
        );
        await db.execute(
          'CREATE TABLE activities(id TEXT PRIMARY KEY, userId TEXT, payload TEXT, updatedAt INTEGER)',
        );
        await db.execute(
          'CREATE TABLE foods(id TEXT PRIMARY KEY, userId TEXT, payload TEXT, updatedAt INTEGER)',
        );
        await db.execute(
          'CREATE TABLE sleeps(id TEXT PRIMARY KEY, userId TEXT, payload TEXT, updatedAt INTEGER)',
        );
        await db.execute(
          'CREATE TABLE habits(id TEXT PRIMARY KEY, userId TEXT, payload TEXT, updatedAt INTEGER)',
        );
        await db.execute(
          'CREATE TABLE alerts(id TEXT PRIMARY KEY, userId TEXT, payload TEXT, updatedAt INTEGER)',
        );
        await db.execute(
          'CREATE TABLE sos_events(id TEXT PRIMARY KEY, userId TEXT, payload TEXT, updatedAt INTEGER)',
        );
      },
    );
  }

  Future<void> upsert(String table, String id, Map<String, dynamic> payload) async {
    final db = await database;
    await db.insert(
      table,
      {
        'id': id,
        'userId': payload['userId'],
        'payload': jsonEncode(payload),
        'updatedAt': DateTime.now().millisecondsSinceEpoch,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getAll(String table, String userId) async {
    final db = await database;
    final rows = await db.query(
      table,
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'updatedAt DESC',
    );
    return rows
        .map((row) => jsonDecode(row['payload'] as String) as Map<String, dynamic>)
        .toList();
  }

  Future<void> delete(String table, String id) async {
    final db = await database;
    await db.delete(table, where: 'id = ?', whereArgs: [id]);
  }
}
