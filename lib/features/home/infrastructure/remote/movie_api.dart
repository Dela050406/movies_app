import 'dart:convert';
import 'dart:io';

import 'package:movies_app/features/home/infrastructure/remote/movie_dto.dart';
import 'package:http/http.dart' as http;

class MovieApi {
  final String url = 'https://ghibliapi.vercel.app/films';

  Future<List<MovieDto>> getMovies() async {
    final http.Response response = await http.get(Uri.parse(url));

    if (response.statusCode == HttpStatus.ok) {
      final List jsons = jsonDecode(response.body);
      return jsons.map((json) => MovieDto.fromJson(json)).toList();
    }

    throw Exception('Failed to load movies');
  }
}
