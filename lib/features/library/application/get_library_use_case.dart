import 'package:movies_app/features/home/domain/movie.dart';
import 'package:movies_app/features/library/domain/library_repository.dart';

class GetLibraryUseCase {
  final LibraryRepository repository;

  const new({required this.repository});

  Future<List<Movie>> execute() {
    return repository.getMovies();
  }
}
