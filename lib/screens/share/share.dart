import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/screens/share/widgets/share_buttons.dart';
import 'package:fortune_cookie_app/screens/share/widgets/share_card.dart';
import 'package:fortune_cookie_app/utils/app_colors.dart';
import 'package:fortune_cookie_app/utils/app_size.dart';

class SharePage extends StatefulWidget {
  const SharePage({super.key, required this.fortune});

  final String fortune;

  @override
  State<SharePage> createState() => _SharePageState();
}

class _SharePageState extends State<SharePage> {
  final GlobalKey _shareCardKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.white),
        title: const Text(
          "Share Fortune",
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontFamily: "PlayfairDisplay",
          ),
        ),
      ),
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSize.spaceXL),
          child: Column(
            children: [
              const SizedBox(height: AppSize.spaceXXL),

              Expanded(
                child: RepaintBoundary(
                  key: _shareCardKey,
                  child: ShareCard(fortune: widget.fortune),
                ),
              ),

              const SizedBox(height: AppSize.spaceXL),

              ShareButtons(fortune: widget.fortune, repaintKey: _shareCardKey),
            ],
          ),
        ),
      ),
    );
  }
}
