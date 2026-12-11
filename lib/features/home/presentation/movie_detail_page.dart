import 'package:movies_app/features/home/domain/movie.dart';
import 'package:movies_app/features/home/presentation/home_view_model.dart';
import 'package:flutter/material.dart';

class MovieDetailPage extends StatelessWidget {
  const new({super.key, required this.movie, required this.viewModel});
  final Movie movie;
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: MediaQuery.of(context).size.height * 0.40,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: movie.id,
                child: Image.network(
                  movie.image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Text(
                movie.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text('Director: ${movie.director}'),
              Text('Producer: ${movie.producer}'),
              Text('Year: ${movie.year}'),
              Text('Duration (min): ${movie.duration}'),
              Text('Score: ${movie.score}'),
              Text(movie.description),
              ListenableBuilder(
                listenable: viewModel,
                builder: (context, child) {
                  final Movie? saved = viewModel.findInLibrary(movie.id);

                  return Column(
                    spacing: 8,
                    children: [
                      FilledButton.icon(
                        onPressed: () => viewModel.toggleWatched(movie),
                        icon: Icon(
                          saved != null
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                        ),
                        label: Text(
                          saved != null
                              ? 'Watched (unmark)'
                              : 'Mark as watched',
                        ),
                      ),
                      if (saved != null)
                        Text('Watched on ${saved.watchedAt!.split('T').first}'),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
