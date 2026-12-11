import 'package:movies_app/features/home/domain/movie.dart';
import 'package:movies_app/features/home/domain/movie_repository.dart';

class GetMoviesUseCase {
  final MovieRepository repository;

  const new({required this.repository});

  Future<List<Movie>> execute() async {
    return await repository.getMovies();
  }
}
