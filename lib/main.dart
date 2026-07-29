import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/app.dart';
import 'package:fortune_cookie_app/models/fortune_history.dart';
import 'package:fortune_cookie_app/providers/fortune_provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(FortuneHistoryAdapter());
  await Hive.openBox<FortuneHistory>('fortune_history');

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => FortuneProvider())],
      child: const MyApp(),
    ),
  );
}
