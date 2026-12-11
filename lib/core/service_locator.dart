import 'package:movies_app/core/app_database.dart';
import 'package:movies_app/features/library/application/get_library_use_case.dart';
import 'package:movies_app/features/library/application/toggle_watched_use_case.dart';
import 'package:movies_app/features/library/domain/library_repository.dart';
import 'package:movies_app/features/library/infrastructure/library_dao.dart';
import 'package:movies_app/features/library/infrastructure/library_repository_impl.dart';
import 'package:movies_app/features/home/application/get_movies_use_case.dart';
import 'package:movies_app/features/home/domain/movie_repository.dart';
import 'package:movies_app/features/home/infrastructure/movie_repository_impl.dart';
import 'package:movies_app/features/home/infrastructure/remote/movie_api.dart';
import 'package:movies_app/features/home/presentation/home_view_model.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<LibraryDao>(
    () => LibraryDao(appDatabase: getIt<AppDatabase>()),
  );

  getIt.registerLazySingleton<LibraryRepository>(
    () => LibraryRepositoryImpl(dao: getIt<LibraryDao>()),
  );

  getIt.registerLazySingleton<GetLibraryUseCase>(
    () => GetLibraryUseCase(repository: getIt<LibraryRepository>()),
  );

  getIt.registerLazySingleton<ToggleWatchedUseCase>(
    () => ToggleWatchedUseCase(repository: getIt<LibraryRepository>()),
  );

  getIt.registerLazySingleton<MovieApi>(() => MovieApi());
  getIt.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(api: getIt<MovieApi>()),
  );
  getIt.registerLazySingleton<GetMoviesUseCase>(
    () => GetMoviesUseCase(repository: getIt<MovieRepository>()),
  );
  getIt.registerLazySingleton<HomeViewModel>(
    () => HomeViewModel(
      getMovies: getIt<GetMoviesUseCase>(),
      getLibrary: getIt<GetLibraryUseCase>(),
      toggleWatchedMovie: getIt<ToggleWatchedUseCase>(),
    ),
  );
}
