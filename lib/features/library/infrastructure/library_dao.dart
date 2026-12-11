import 'package:movies_app/core/app_database.dart';
import 'package:movies_app/features/home/domain/movie.dart';
import 'package:sqflite/sqflite.dart';

class LibraryDao {
  final AppDatabase appDatabase;

  const new({required this.appDatabase});

  Future<List<Movie>> getMovies() async {
    final Database database = await appDatabase.database;
    final maps = await database.query('library');

    return maps
        .map(
          (map) => Movie(
            id: map['id'] as String,
            title: map['title'] as String,
            director: map['director'] as String,
            image: map['image'] as String,
            producer: map['producer'] as String,
            year: map['year'] as int,
            duration: map['duration'] as int,
            score: map['score'] as int,
            description: map['description'] as String,
            watchedAt: map['watched_at'] as String,
          ),
        )
        .toList();
  }

  Future<void> addMovie(Movie movie) async {
    final Database database = await appDatabase.database;
    await database.insert('library', {
      'id': movie.id,
      'title': movie.title,
      'director': movie.director,
      'image': movie.image,
      'producer': movie.producer,
      'year': movie.year,
      'duration': movie.duration,
      'score': movie.score,
      'description': movie.description,
      'watched_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeMovie(String id) async {
    final Database database = await appDatabase.database;
    await database.delete('library', where: 'id = ?', whereArgs: [id]);
  }
}
