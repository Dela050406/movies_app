class MovieDto {
  final String id;
  final String title;
  final String director;
  final String image;
  final String producer;
  final int year;
  final int duration;
  final int score;
  final String description;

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
  });

  factory MovieDto.fromJson(Map<String, dynamic> json) {
    return MovieDto(
      id: json['id'],
      title: json['title'],
      director: json['director'],
      image: json['image'],
      producer: json['producer'],
      year: int.parse(json['release_date']),
      duration: int.parse(json['running_time']),
      score: int.parse(json['rt_score']),
      description: json['description'],
    );
  }
}
