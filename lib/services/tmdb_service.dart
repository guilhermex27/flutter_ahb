import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';
import '../models/content_item.dart';

class TmdbService {
  final String _apiKey = AppConstants.tmdbApiKey;
  final String _baseUrl = AppConstants.tmdbBaseUrl;

  Future<List<ContentItem>> getPopularMovies() async {
    final url = Uri.parse("$_baseUrl/movie/popular?api_key=$_apiKey&language=pt-BR");
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Erro ao buscar filmes populares");
    }

    final data = jsonDecode(response.body);
    final results = data['results'] as List;

    return results
        .map((e) => ContentItem.fromJsonMovie(e))
        .toList();
  }

  Future<List<ContentItem>> getPopularSeries() async {
    final url = Uri.parse("$_baseUrl/tv/popular?api_key=$_apiKey&language=pt-BR");
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Erro ao buscar séries populares");
    }

    final data = jsonDecode(response.body);
    final results = data['results'] as List;

    return results
        .map((e) => ContentItem.fromJsonSeries(e))
        .toList();
  }

  Future<List<ContentItem>> searchMovies(String query) async {
    final url = Uri.parse("$_baseUrl/search/movie?api_key=$_apiKey&language=pt-BR&query=$query");
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Erro ao buscar filmes");
    }

    final data = jsonDecode(response.body);
    final results = data['results'] as List;

    return results
        .map((e) => ContentItem.fromJsonMovie(e))
        .toList();
  }

  Future<List<ContentItem>> searchSeries(String query) async {
    final url = Uri.parse("$_baseUrl/search/tv?api_key=$_apiKey&language=pt-BR&query=$query");
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Erro ao buscar séries");
    }

    final data = jsonDecode(response.body);
    final results = data['results'] as List;

    return results
        .map((e) => ContentItem.fromJsonSeries(e))
        .toList();
  }

}