import 'package:flutter/material.dart';
import '../data/checklist_repository.dart';
import '../models/content_item.dart';
import '../widgets/content_title.dart';
import 'detail_page.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final allItems = ChecklistRepository.items;

    final movies = allItems.where((e) => e.isMovie).toList();
    final series = allItems.where((e) => !e.isMovie).toList();
    final watched = allItems.where((e) => e.watched).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Categorias"),
        bottom: TabBar(
          controller: tabController,
          tabs: const [
            Tab(icon: Icon(Icons.movie), text: "Filmes"),
            Tab(icon: Icon(Icons.tv), text: "Séries"),
            Tab(icon: Icon(Icons.check_circle), text: "Assistidos"),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          _buildList(movies),
          _buildList(series),
          _buildList(watched),
        ],
      ),
    );
  }

  Widget _buildList(List<ContentItem> items) {
    if (items.isEmpty) {
      return const Center(
        child: Text(
          "Nenhum item aqui ainda...",
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (_, i) {
        final item = items[i];

        return ContentTile(
          item: item,
          allowWatchToggle: false,
          onToggleWatched: () {
            item.watched = !item.watched;
            ChecklistRepository.updateItem(item);
            setState(() {});
            _refresh();
          },
          onOpenDetails: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailPage(item: item)),
            ).then((deleted) {
              if (deleted == true) setState(() {});
            });
          },
        );
      },
    );
  }
}