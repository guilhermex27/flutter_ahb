import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/content_item.dart';

class ContentTile extends StatelessWidget {
  final ContentItem item;
  final VoidCallback onToggleWatched;
  final VoidCallback onOpenDetails;
  final VoidCallback? onDelete;
  final bool allowWatchToggle;

  const ContentTile({
    super.key,
    required this.item,
    required this.onToggleWatched,
    required this.onOpenDetails,
    this.onDelete,
    this.allowWatchToggle = true,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = item.posterUrl.isNotEmpty
        ? "${AppConstants.tmdbImageBase}${item.posterUrl}"
        : null;

    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: imageUrl != null
            ? Image.network(imageUrl, width: 50, height: 70, fit: BoxFit.cover)
            : Container(
          width: 50,
          height: 70,
          color: Colors.grey,
          child: const Icon(Icons.image_not_supported),
        ),
      ),
      title: Text(item.title),
      subtitle: Text(item.isMovie ? "Filme" : "Série"),
      trailing: allowWatchToggle
          ? IconButton(
        icon: Icon(
          item.watched ? Icons.check_circle : Icons.radio_button_unchecked,
          color: item.watched ? Colors.green : Colors.grey,
        ),
        onPressed: onToggleWatched,
      ) : null,
      onTap: onOpenDetails,
    );
  }
}