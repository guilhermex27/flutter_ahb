import 'package:flutter/material.dart';
import '../data/checklist_repository.dart';
import '../models/content_item.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/content_title.dart';
import 'catalog_page.dart';
import 'categories_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void _openCatalog(bool isMovie) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CatalogPage(isMovie: isMovie)),
    ).then((_) {
      setState(() {});
    });
  }

  void _toggleWatched(ContentItem item) {
    setState(() {
      item.watched = !item.watched;
      ChecklistRepository.updateItem(item);
    });
  }

  void _openDetails(ContentItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailPage(item: item)),
    ).then((deleted) {
      if (deleted == true) setState(() {});
    });
  }

  void _handleMenu(String value) async {
    if (value == "clear_watched") {
      final confirm = await showConfirmDialog(
        context,
        title: "Remover assistidos",
        message: "Deseja remover todos os itens marcados como assistidos?",
      );

      if (confirm) {
        ChecklistRepository.clearWatched();
        setState(() {});
      }
    }

    if (value == "clear_all") {
      final confirm = await showConfirmDialog(
        context,
        title: "Remover tudo",
        message: "Tem certeza que deseja apagar toda a sua checklist?",
      );

      if (confirm) {
        ChecklistRepository.clearAll();
        setState(() {});
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    final items = ChecklistRepository.items;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Minha Checklist"),
        actions: [
          IconButton(
            icon: const Icon(Icons.movie),
            tooltip: "Catálogo de Filmes",
            onPressed: () => _openCatalog(true),
          ),
          IconButton(
            icon: const Icon(Icons.tv),
            tooltip: "Catálogo de Séries",
            onPressed: () => _openCatalog(false),
          ),
          IconButton(
            icon: const Icon(Icons.category),
            tooltip: "Categorias",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CategoriesPage()),
              );
            },
          ),
          PopupMenuButton<String>(
            onSelected: _handleMenu,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: "clear_watched",
                child: Text("Remover assistidos"),
              ),
              const PopupMenuItem(
                value: "clear_all",
                child: Text("Remover todos"),
              ),
            ],
          ),
        ],
      ),
      body: items.isEmpty
          ? const Center(
        child: Text(
          "Nenhum item na checklist.\nUse o catálogo para adicionar!",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, i) {
          final item = items[i];
          return ContentTile(
            item: item,
            onToggleWatched: () => _toggleWatched(item),
            onOpenDetails: () => _openDetails(item),
            allowWatchToggle: true,
            onDelete: () {
              ChecklistRepository.removeItem(item);
              setState(() {});
            },
          );
        },
      ),
    );
  }
}