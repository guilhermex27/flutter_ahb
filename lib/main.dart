import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/content_item.dart';
import 'data/checklist_repository.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(ContentItemAdapter());

  await ChecklistRepository.init();

  runApp(const ChecklistApp());
}
