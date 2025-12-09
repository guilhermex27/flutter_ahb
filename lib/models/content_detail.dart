class ContentDetail {
  final String overview;
  final double rating;
  final List<String> genres;
  final String releaseDate;

  ContentDetail({
    required this.overview,
    required this.rating,
    required this.genres,
    required this.releaseDate,
  });

  factory ContentDetail.fromJson(Map<String, dynamic> json) {
    return ContentDetail(
      overview: json["overview"] ?? "Sem descrição disponível.",
      rating: (json["vote_average"] ?? 0).toDouble(),
      releaseDate: json["release_date"] ?? json["first_air_date"] ?? "Desconhecida",
      genres: (json["genres"] as List<dynamic>)
          .map((g) => g["name"].toString())
          .toList(),
    );
  }
}