import 'package:movies_app/features/home/domain/movie.dart';
import 'package:movies_app/features/home/presentation/movie_card.dart';
import 'package:movies_app/features/home/presentation/movie_detail_page.dart';
import 'package:movies_app/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.viewModel});
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (viewModel.errorMessage != null) {
          return Center(child: Text(viewModel.errorMessage!));
        }

        return ListView.builder(
          itemCount: viewModel.movies.length,
          itemBuilder: (context, index) {
            Movie movie = viewModel.movies[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      MovieDetailPage(movie: movie, viewModel: viewModel),
                ),
              ),
              child: MovieCard(movie: movie),
            );
          },
        );
      },
    );
  }
}
