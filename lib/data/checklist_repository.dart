import 'package:hive/hive.dart';
import '../models/content_item.dart';

class ChecklistRepository {
  static late Box<ContentItem> _box;

  static Future<void> init() async {
    _box = await Hive.openBox<ContentItem>('checklist');
  }

  static List<ContentItem> get items => _box.values.toList();

  static void addItem(ContentItem item) {
    _box.put(item.id, item);
  }

  static void removeItem(ContentItem item) {
    _box.delete(item.id);
  }

  static void clearAll() {
    _box.clear();
  }

  static void clearWatched() {
    final watchedItems = _box.values.where((e) => e.watched).toList();
    for (final item in watchedItems) {
      _box.delete(item.id);
    }
  }

  static bool contains(ContentItem item) {
    return _box.containsKey(item.id);
  }

  static void updateItem(ContentItem item) {
    _box.put(item.id, item);
  }
}