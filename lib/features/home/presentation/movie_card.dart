import 'package:movies_app/features/home/domain/movie.dart';
import 'package:flutter/material.dart';

class MovieCard extends StatelessWidget {
  const new({super.key, required this.movie, this.onDelete});
  final Movie movie;

  /// Only the library sends it, to show the delete button
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Hero(
                tag: movie.id,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.network(
                    movie.image,
                    width: double.infinity,
                    height: 240,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (onDelete != null)
                Align(
                  alignment: AlignmentGeometry.topEnd,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: IconButton.filledTonal(
                      onPressed: onDelete,
                      icon: Icon(Icons.delete),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(movie.director),
                Text('${movie.year}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
