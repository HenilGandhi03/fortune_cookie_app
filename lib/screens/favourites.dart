import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/fortune_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_size.dart';

class FavouritesPage extends StatelessWidget {
  const FavouritesPage({super.key, required this.onShareFortune});

  final ValueChanged<String> onShareFortune;

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FortuneProvider>().favorites;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.white),
        title: const Text(
          "Favourites",
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontFamily: "PlayfairDisplay",
          ),
        ),
      ),
      body: favorites.isEmpty
          ? const Center(
              child: Text(
                'Your favourite fortunes will appear here.',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: AppSize.fontL,
                ),
                textAlign: TextAlign.center,
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppSize.spaceL),
              itemCount: favorites.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: AppSize.spaceM),
              itemBuilder: (_, index) {
                final item = favorites[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(AppSize.radiusM),
                  onTap: () => onShareFortune(item.fortune),
                  child: Container(
                    padding: const EdgeInsets.all(AppSize.spaceLL),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(AppSize.radiusM),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.fortune,
                            style: const TextStyle(
                              fontSize: AppSize.fontM,
                              height: AppSize.lineHeightNormal,
                              color: AppColors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSize.spaceM),
                        IconButton(
                          onPressed: () => context
                              .read<FortuneProvider>()
                              .toggleFavorite(item),
                          icon: const Icon(
                            Icons.star_rounded,
                            color: AppColors.accent,
                          ),
                        ),
                        Icon(
                          Icons.share,
                          size: AppSize.iconM,
                          color: AppColors.grey,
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
