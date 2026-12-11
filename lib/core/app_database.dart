import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Future<Database>? _database;
  Future<Database> get database => _database ??= _openDatabase();

  Future<Database> _openDatabase() async {
    final path = join(await getDatabasesPath(), 'movies_app.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          create table library (
            id text primary key,
            title text,
            director text,
            image text,
            producer text,
            year integer,
            duration integer,
            score integer,
            description text,
            watched_at text
          )
        ''');
      },
    );
  }
}
