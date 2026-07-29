import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/navbar/bottom_navbar.dart';
import 'package:fortune_cookie_app/providers/fortune_provider.dart';
import 'package:fortune_cookie_app/repositories/fortune_repository.dart';
import 'package:fortune_cookie_app/screens/FortuneScreen.dart';
import 'package:fortune_cookie_app/screens/all_fortunes.dart';
import 'package:fortune_cookie_app/screens/favourites.dart';
import 'package:fortune_cookie_app/screens/share/share.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String currentFortune = "Lets Decide Your Fortune for Today";
  int currentIndex = 0;
  final FortuneRepository repository = FortuneRepository();

  void _generateFortune() {
    final fortune = repository.randomFortune();

    context.read<FortuneProvider>().setFortune(fortune);

    setState(() {
      currentFortune = fortune;
    });
  }

  void _shareFortune(String fortune) {
    setState(() {
      currentFortune = fortune;
      currentIndex = 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      FortuneScreen(
        fortune: currentFortune,
        onGenerate: _generateFortune,
        onShare: () {
          setState(() {
            currentIndex = 3;
          });
        },
      ),
      AllFortunesPage(onShareFortune: _shareFortune),
      FavouritesPage(onShareFortune: _shareFortune),
      SharePage(fortune: currentFortune),
    ];
    return Scaffold(
      backgroundColor: const Color(0xff1D1242),

      body: pages[currentIndex],

      bottomNavigationBar: BottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
