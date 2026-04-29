import 'package:new_app/models/UserModel.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class Databasehelper {
  static final Databasehelper instance = Databasehelper._init();
  static Database? _database;

  Databasehelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('users.db');

    return _database!;
  }

  Future<Database> _initDB(String filName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filName);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
        
      CREATE TABLE users (
        id INTEGER PRIMARY KEY ,
        name TEXT NOT NULL ,
        username TEXT NOT NULL ,
        email  TEXT NOT NULL, 
        address TEXT NOT NULL,
        phone   TEXT NOT NULL,
        website TEXT NOT NULL ,
        company TEXT NOT NULL

        )
    ''');
  }

    Future<void> insertUsers(List<UserModel> users) async {
        final db = await database;
        final batch = db.batch();
      for (final user in users) {
        batch.insert('users', user.toMap(),
            conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }

    Future<List<UserModel>> getUsers() async {
    final db = await database;
    final maps = await db.query('users');
    return maps.map((m) => UserModel.fromMap(m)).toList();
  }
}
