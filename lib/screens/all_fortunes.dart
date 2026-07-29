import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/fortune_history.dart';
import '../providers/fortune_provider.dart';

class AllFortunesPage extends StatelessWidget {
  const AllFortunesPage({super.key, required this.onShareFortune});

  final ValueChanged<String> onShareFortune;

  @override
  Widget build(BuildContext context) {
    final history = context.watch<FortuneProvider>().history;

    return Scaffold(
      backgroundColor: const Color(0xff1D1242),
      appBar: AppBar(
        backgroundColor: const Color(0xff1D1242),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "All Fortunes",
          style: TextStyle(
            color: Colors.white,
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
                "No fortunes yet",
                style: TextStyle(color: Colors.white70),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: history.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, index) {
                final item = history[index];

                return Dismissible(
                  key: ValueKey(item.key),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) =>
                      context.read<FortuneProvider>().removeFortune(item),
                  child: FortuneTile(
                    item: item,
                    isLatest: index == 0,
                    onToggleFavorite: () =>
                        context.read<FortuneProvider>().toggleFavorite(item),
                    onTap: () => onShareFortune(item.fortune),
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
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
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
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: isLatest
              ? const LinearGradient(
                  colors: [Color(0xff7B61FF), Color(0xff5A45D6)],
                )
              : null,
          color: isLatest ? null : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              blurRadius: 8,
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
                  fontSize: 17,
                  height: 1.45,
                  color: isLatest ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: 12),
            IconButton(
              onPressed: onToggleFavorite,
              icon: Icon(
                item.isFavorite
                    ? Icons.star_rounded
                    : Icons.star_border_rounded,
                color: item.isFavorite
                    ? Colors.amberAccent
                    : (isLatest ? Colors.amberAccent : Colors.grey.shade400),
              ),
            ),
            Icon(
              Icons.share,
              size: 20,
              color: isLatest ? Colors.white70 : Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}
