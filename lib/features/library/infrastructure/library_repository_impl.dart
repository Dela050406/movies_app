import 'package:movies_app/features/home/domain/movie.dart';
import 'package:movies_app/features/library/domain/library_repository.dart';
import 'package:movies_app/features/library/infrastructure/library_dao.dart';

class LibraryRepositoryImpl implements LibraryRepository {
  final LibraryDao dao;

  const new({required this.dao});

  @override
  Future<List<Movie>> getMovies() {
    return dao.getMovies();
  }

  @override
  Future<void> addMovie(Movie movie) {
    return dao.addMovie(movie);
  }

  @override
  Future<void> removeMovie(String id) {
    return dao.removeMovie(id);
  }
}
