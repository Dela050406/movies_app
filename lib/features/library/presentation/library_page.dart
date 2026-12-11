import 'package:movies_app/features/home/domain/movie.dart';
import 'package:movies_app/features/home/presentation/movie_card.dart';
import 'package:movies_app/features/home/presentation/movie_detail_page.dart';
import 'package:movies_app/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class LibraryPage extends StatelessWidget {
  const new({super.key, required this.viewModel});
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.library.isEmpty) {
          return Center(child: Text('Your library is empty'));
        }

        return ListView.builder(
          itemCount: viewModel.library.length,
          itemBuilder: (context, index) {
            Movie movie = viewModel.library[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      MovieDetailPage(movie: movie, viewModel: viewModel),
                ),
              ),
              child: MovieCard(
                movie: movie,
                onDelete: () => viewModel.toggleWatched(movie),
              ),
            );
          },
        );
      },
    );
  }
}
