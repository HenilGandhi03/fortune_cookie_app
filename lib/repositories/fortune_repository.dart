import 'dart:math';

import 'package:fortune_cookie_app/data/fortune_data.dart';

class FortuneRepository {
  final _random = Random();
  String randomFortune() {
    return fortuneList[_random.nextInt(fortuneList.length)];
  }
}
