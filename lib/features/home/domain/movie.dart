class Movie {
  final String id;
  final String title;
  final String director;
  final String image;
  final String producer;
  final int year;
  final int duration;
  final int score;
  final String description;

  /// Date when it was marked (null if it is not in the library)
  final String? watchedAt;

  const new({
    required this.id,
    required this.title,
    required this.director,
    required this.image,
    required this.producer,
    required this.year,
    required this.duration,
    required this.score,
    required this.description,
    this.watchedAt,
  });
}
