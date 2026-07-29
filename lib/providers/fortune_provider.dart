import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/fortune_history.dart';

class FortuneProvider extends ChangeNotifier {
  final Box<FortuneHistory> _box = Hive.box<FortuneHistory>('fortune_history');

  String _fortune = "Let's Decide Your Fortune for Today";

  String get fortune => _fortune;

  List<FortuneHistory> get history => _box.values.toList().reversed.toList();

  List<FortuneHistory> get favorites =>
      history.where((item) => item.isFavorite).toList();

  FortuneHistory? get currentEntry => _box.isEmpty ? null : _box.values.last;

  bool get isCurrentFavorite => currentEntry?.isFavorite ?? false;

  void toggleCurrentFavorite() {
    final entry = currentEntry;
    if (entry == null) return;
    toggleFavorite(entry);
  }

  void setFortune(String fortune) {
    _fortune = fortune;

    if (_box.isEmpty || _box.values.last.fortune != fortune) {
      _box.add(FortuneHistory(fortune: fortune, date: DateTime.now()));
    }

    notifyListeners();
  }

  void toggleFavorite(FortuneHistory item) {
    item.isFavorite = !item.isFavorite;
    item.save();
    notifyListeners();
  }

  Future<void> removeFortune(FortuneHistory item) async {
    await item.delete();
    notifyListeners();
  }

  Future<void> clearHistory() async {
    await _box.clear();
    notifyListeners();
  }
}
