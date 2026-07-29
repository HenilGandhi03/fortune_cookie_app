import 'package:hive/hive.dart';

part 'fortune_history.g.dart';

@HiveType(typeId: 0)
class FortuneHistory extends HiveObject {
  @HiveField(0)
  final String fortune;

  @HiveField(1)
  final DateTime date;

  @HiveField(2)
  bool isFavorite;

  FortuneHistory({
    required this.fortune,
    required this.date,
    this.isFavorite = false,
  });
}
