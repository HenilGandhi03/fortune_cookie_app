import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/utils/app_colors.dart';
import 'package:fortune_cookie_app/widgets/fortune_divider.dart';

class FortuneCard extends StatelessWidget {
  const FortuneCard({
    super.key,
    required this.fortune,
    required this.shareFortune,
  });

  final String fortune;

  final VoidCallback shareFortune;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xffFFF9F0),
            borderRadius: BorderRadius.circular(36),
            border: Border.all(color: const Color(0xffF4C66C), width: 5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              FortuneDivider(),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  fortune,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    height: 1.5,
                    color: AppColors.navBar,
                    fontWeight: FontWeight.w600,
                    fontFamily: "PlayfairDisplay",
                  ),
                ),
              ),

              FortuneDivider(),
              const SizedBox(height: 10),
            ],
          ),
        ),

        Positioned(
          right: 16,

          child: IconButton(
            icon: const Icon(Icons.share, color: AppColors.accent),
            onPressed: shareFortune,
          ),
        ),
      ],
    );
  }
}
