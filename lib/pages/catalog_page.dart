import 'package:flutter/material.dart';
import '../models/content_item.dart';
import '../services/tmdb_service.dart';
import '../core/constants.dart';
import 'detail_page.dart';

class CatalogPage extends StatefulWidget {
  final bool isMovie;

  const CatalogPage({super.key, required this.isMovie});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final TmdbService service = TmdbService();
  late Future<List<ContentItem>> futureItems;
  List<ContentItem> searchResults = [];
  bool searching = false;

  @override
  void initState() {
    super.initState();
    futureItems = widget.isMovie
        ? service.getPopularMovies()
        : service.getPopularSeries();
  }

  Future<void> _search(String query) async {
    if (query.trim().isEmpty) {
      setState(() => searching = false);
      return;
    }

    final results = widget.isMovie
        ? await service.searchMovies(query)
        : await service.searchSeries(query);

    setState(() {
      searching = true;
      searchResults = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isMovie ? "Filmes" : "Séries"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: SearchBar(
              hintText: "Buscar...",
              leading: const Icon(Icons.search),
              onSubmitted: _search,
            ),
          ),
        ),
      ),
      body: searching
          ? _buildGrid(searchResults)
          : FutureBuilder<List<ContentItem>>(
        future: futureItems,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return _buildGrid(snapshot.data!);
        },
      ),
    );
  }

  Widget _buildGrid(List<ContentItem> items) {
    if (items.isEmpty) {
      return const Center(
        child: Text(
          "Nenhum resultado encontrado.",
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.62,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final item = items[i];
        final imageUrl = item.posterUrl.isNotEmpty
            ? "${AppConstants.tmdbImageBase}${item.posterUrl}"
            : null;

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailPage(item: item)),
            );
          },
          child: Column(
            children: [
              Expanded(
                child: imageUrl != null
                    ? Image.network(imageUrl, fit: BoxFit.cover)
                    : Container(
                  color: Colors.grey,
                  child: const Icon(Icons.image_not_supported),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              )
            ],
          ),
        );
      },
    );
  }
}