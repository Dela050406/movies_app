import 'package:movies_app/features/home/domain/movie.dart';
import 'package:movies_app/features/library/domain/library_repository.dart';

class ToggleWatchedUseCase {
  final LibraryRepository repository;

  const new({required this.repository});

  Future<void> execute(Movie movie) async {
    final List<Movie> movies = await repository.getMovies();
    movies.any((item) => item.id == movie.id)
        ? await repository.removeMovie(movie.id)
        : await repository.addMovie(movie);
  }
}
