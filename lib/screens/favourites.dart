import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/fortune_provider.dart';

class FavouritesPage extends StatelessWidget {
  const FavouritesPage({super.key, required this.onShareFortune});

  final ValueChanged<String> onShareFortune;

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FortuneProvider>().favorites;

    return Scaffold(
      backgroundColor: const Color(0xff1D1242),
      appBar: AppBar(
        backgroundColor: const Color(0xff1D1242),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Favourites",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: "PlayfairDisplay",
          ),
        ),
      ),
      body: favorites.isEmpty
          ? const Center(
              child: Text(
                'Your favourite fortunes will appear here.',
                style: TextStyle(color: Colors.white70, fontSize: 18),
                textAlign: TextAlign.center,
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, index) {
                final item = favorites[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => onShareFortune(item.fortune),
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.fortune,
                            style: const TextStyle(
                              fontSize: 17,
                              height: 1.45,
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        IconButton(
                          onPressed: () => context
                              .read<FortuneProvider>()
                              .toggleFavorite(item),
                          icon: const Icon(
                            Icons.star_rounded,
                            color: Colors.amberAccent,
                          ),
                        ),
                        Icon(
                          Icons.share,
                          size: 20,
                          color: Colors.grey.shade400,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
