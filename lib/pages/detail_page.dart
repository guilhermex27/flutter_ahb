import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../data/checklist_repository.dart';
import '../models/content_detail.dart';
import '../models/content_item.dart';
import '../widgets/confirm_dialog.dart';
import '../services/tmdb_details_service.dart';

class DetailPage extends StatefulWidget {
  final ContentItem item;

  const DetailPage({super.key, required this.item});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool added = false;
  ContentDetail? details;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    added = ChecklistRepository.contains(widget.item);
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    try {
      details = await TMDbDetailsService.fetchDetails(
        id: widget.item.id,
        isMovie: widget.item.isMovie,
      );
    } catch (e) {
      details = null;
    }

    setState(() => loading = false);
  }

  void _addToChecklist() {
    ChecklistRepository.addItem(widget.item);
    setState(() => added = true);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Adicionado à checklist!"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _deleteItem() async {
    final confirm = await showConfirmDialog(
      context,
      title: "Remover item",
      message: "Deseja remover este item do checklist?",
    );

    if (confirm) {
      ChecklistRepository.removeItem(widget.item);
      Navigator.pop(context, true); // atualiza lista anterior
    }
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = widget.item.posterUrl.isNotEmpty
        ? "${AppConstants.tmdbImageBase}${widget.item.posterUrl}"
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item.title),
        actions: [
          IconButton(
            icon: Icon(
              added ? Icons.check_circle : Icons.add,
              color: added ? Colors.green : null,
            ),
            onPressed: added ? null : _addToChecklist,
          ),

          if (added)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: _deleteItem,
            ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(imageUrl),
              ),

            const SizedBox(height: 20),

            Text(
              widget.item.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              details!.genres.join(" • "),
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Icon(Icons.star, color: Colors.amber.shade700),
                const SizedBox(width: 6),
                Text(
                  "${details!.rating.toStringAsFixed(1)} / 10",
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Sinopse",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              details!.overview,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}