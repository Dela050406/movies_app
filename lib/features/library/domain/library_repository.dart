import 'package:movies_app/features/home/domain/movie.dart';

abstract class LibraryRepository {
  Future<List<Movie>> getMovies();
  Future<void> addMovie(Movie movie);
  Future<void> removeMovie(String id);
}
