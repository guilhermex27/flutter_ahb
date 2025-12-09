import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';
import '../models/content_detail.dart';

class TMDbDetailsService {
  static Future<ContentDetail> fetchDetails({
    required String id,
    required bool isMovie,
  }) async {
    final type = isMovie ? "movie" : "tv";
    final url = Uri.parse(
      "${AppConstants.tmdbBaseUrl}/$type/$id?api_key=${AppConstants.tmdbApiKey}&language=pt-BR",
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception("Erro ao carregar detalhes");
    }

    final data = json.decode(response.body);
    return ContentDetail.fromJson(data);
  }
}