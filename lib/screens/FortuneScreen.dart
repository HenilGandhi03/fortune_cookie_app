import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fortune_cookie_app/providers/fortune_provider.dart';
import 'package:fortune_cookie_app/widgets/fortune_button.dart';
import 'package:fortune_cookie_app/widgets/fortune_card.dart';
import 'package:fortune_cookie_app/widgets/home_page_header.dart';
import 'package:provider/provider.dart';
import 'package:fortune_cookie_app/utils/app_colors.dart';
import 'package:fortune_cookie_app/utils/app_size.dart';

class FortuneScreen extends StatefulWidget {
  const FortuneScreen({
    super.key,
    required this.fortune,
    required this.onGenerate,
    required this.onShare,
  });
  final String fortune;
  final VoidCallback onGenerate;
  final VoidCallback onShare;

  @override
  State<FortuneScreen> createState() => _FortuneScreenState();
}

class _FortuneScreenState extends State<FortuneScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSize.spaceL),
              child: Column(
                children: [
                  /// Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(
                        Icons.menu,
                        color: AppColors.accent,
                        size: AppSize.iconXXL,
                      ),
                      Consumer<FortuneProvider>(
                        builder: (context, provider, _) => IconButton(
                          onPressed: provider.currentEntry == null
                              ? null
                              : () {
                                  HapticFeedback.lightImpact();
                                  provider.toggleCurrentFavorite();
                                },
                          icon: Icon(
                            provider.isCurrentFavorite
                                ? Icons.star_rounded
                                : Icons.star_border_outlined,
                            color: AppColors.accent,
                            size: AppSize.iconXXL,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const HomePageHeader(),

                  FortuneCard(
                    fortune: widget.fortune,
                    shareFortune: widget.onShare,
                  ),

                  FortuneButton(onTap: widget.onGenerate),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
