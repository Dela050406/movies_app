import 'package:movies_app/features/home/domain/movie.dart';
import 'package:movies_app/features/home/domain/movie_repository.dart';
import 'package:movies_app/features/home/infrastructure/remote/movie_api.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieApi api;

  const new({required this.api});

  @override
  Future<List<Movie>> getMovies() async {
    final dtos = await api.getMovies();

    return dtos
        .map(
          (dto) => Movie(
            id: dto.id,
            title: dto.title,
            director: dto.director,
            image: dto.image,
            producer: dto.producer,
            year: dto.year,
            duration: dto.duration,
            score: dto.score,
            description: dto.description,
          ),
        )
        .toList();
  }
}
