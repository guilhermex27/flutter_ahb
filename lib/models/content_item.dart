import 'package:hive/hive.dart';

part 'content_item.g.dart';

@HiveType(typeId: 1)
class ContentItem {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final bool isMovie;

  @HiveField(3)
  String posterUrl;

  @HiveField(4)
  bool watched;

  ContentItem({
    required this.id,
    required this.title,
    required this.isMovie,
    required this.posterUrl,
    this.watched = false,
  });

  factory ContentItem.fromJsonMovie(Map<String, dynamic> json) {
    return ContentItem(
      id: json["id"].toString(),
      title: json["title"] ?? "Sem título",
      isMovie: true,
      posterUrl: json["poster_path"] ?? "",
    );
  }

  factory ContentItem.fromJsonSeries(Map<String, dynamic> json) {
    return ContentItem(
      id: json["id"].toString(),
      title: json["name"] ?? "Sem título",
      isMovie: false,
      posterUrl: json["poster_path"] ?? "",
    );
  }
}