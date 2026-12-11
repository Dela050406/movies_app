import 'package:movies_app/features/home/application/get_movies_use_case.dart';
import 'package:movies_app/features/home/domain/movie.dart';
import 'package:movies_app/features/library/application/get_library_use_case.dart';
import 'package:movies_app/features/library/application/toggle_watched_use_case.dart';
import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  final GetMoviesUseCase getMovies;
  final GetLibraryUseCase getLibrary;
  final ToggleWatchedUseCase toggleWatchedMovie;

  new({
    required this.getMovies,
    required this.getLibrary,
    required this.toggleWatchedMovie,
  }) {
    loadMovies();
  }

  List<Movie> movies = [];
  List<Movie> library = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadMovies() async {
    isLoading = true;
    notifyListeners();

    // The library is local, so it loads even without internet
    library = await getLibrary.execute();

    try {
      movies = await getMovies.execute();
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Could not load the movies';
    }

    isLoading = false;
    notifyListeners();
  }

  /// Returns the saved movie, or null if it has not been read
  Movie? findInLibrary(String id) {
    return library.where((movie) => movie.id == id).firstOrNull;
  }

  Future<void> toggleWatched(Movie movie) async {
    await toggleWatchedMovie.execute(movie);
    library = await getLibrary.execute();
    notifyListeners();
  }
}
