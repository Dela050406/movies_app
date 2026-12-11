import 'package:movies_app/features/home/domain/movie.dart';

abstract class MovieRepository {
  Future<List<Movie>> getMovies();
}
