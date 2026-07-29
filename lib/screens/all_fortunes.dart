import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/fortune_history.dart';
import '../providers/fortune_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_size.dart';

class AllFortunesPage extends StatelessWidget {
  const AllFortunesPage({super.key, required this.onShareFortune});

  final ValueChanged<String> onShareFortune;

  @override
  Widget build(BuildContext context) {
    final history = context.watch<FortuneProvider>().history;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.white),
        title: const Text(
          "All Fortunes",
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontFamily: "PlayfairDisplay",
          ),
        ),
        actions: [
          if (history.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: "Delete all",
              onPressed: () => _confirmDeleteAll(context),
            ),
        ],
      ),
      body: history.isEmpty
          ? const Center(
              child: Text(
                "No fortunes cookies yet",
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: AppSize.fontXL,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppSize.spaceL),
              itemCount: history.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: AppSize.spaceM),
              itemBuilder: (_, index) {
                final item = history[index];

                return Dismissible(
                  key: ValueKey(item.key),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSize.spaceXXL,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.red,
                      borderRadius: BorderRadius.circular(AppSize.radiusM),
                    ),
                    child: const Icon(Icons.delete, color: AppColors.white),
                  ),
                  onDismissed: (_) =>
                      context.read<FortuneProvider>().removeFortune(item),
                  child: FortuneTile(
                    item: item,
                    isLatest: index == 0,
                    onToggleFavorite: () =>
                        context.read<FortuneProvider>().toggleFavorite(item),
                    onTap: () => {
                      HapticFeedback.lightImpact(),
                      onShareFortune(item.fortune),
                    },
                  ),
                );
              },
            ),
    );
  }

  Future<void> _confirmDeleteAll(BuildContext context) async {
    final provider = context.read<FortuneProvider>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text("Delete all fortunes?"),
        content: const Text(
          "This will permanently remove all your fortune history, including favourites.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text("Delete", style: TextStyle(color: AppColors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      HapticFeedback.mediumImpact();
      await provider.clearHistory();
    }
  }
}

class FortuneTile extends StatelessWidget {
  const FortuneTile({
    super.key,
    required this.item,
    this.isLatest = false,
    required this.onToggleFavorite,
    required this.onTap,
  });

  final FortuneHistory item;
  final bool isLatest;
  final VoidCallback onToggleFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppSize.radiusM),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSize.spaceLL),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSize.radiusM),
          gradient: isLatest
              ? const LinearGradient(
                  colors: [
                    AppColors.latestGradientStart,
                    AppColors.latestGradientEnd,
                  ],
                )
              : null,
          color: isLatest ? null : AppColors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.black,
              blurRadius: AppSize.blurS,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                item.fortune,
                style: TextStyle(
                  fontSize: AppSize.fontM,
                  height: AppSize.lineHeightNormal,
                  color: isLatest ? AppColors.white : AppColors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: AppSize.spaceM),
            IconButton(
              onPressed: onToggleFavorite,
              icon: Icon(
                item.isFavorite
                    ? Icons.star_rounded
                    : Icons.star_border_rounded,
                color: item.isFavorite
                    ? AppColors.accent
                    : (isLatest ? AppColors.accent : AppColors.grey),
              ),
            ),
            Icon(
              Icons.share,
              size: AppSize.iconM,
              color: isLatest ? AppColors.white : AppColors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
