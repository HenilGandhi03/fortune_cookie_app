import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/utils/app_colors.dart';
import 'package:fortune_cookie_app/utils/app_size.dart';

class FortuneButton extends StatelessWidget {
  const FortuneButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.only(top: AppSize.spaceXL),
            width: AppSize.fortuneButtonSize,
            height: AppSize.fortuneButtonSize,
            decoration: BoxDecoration(
              color: AppColors.cardCream,
              borderRadius: BorderRadius.circular(AppSize.radiusRound),
              border: Border.all(
                color: AppColors.accent,
                width: AppSize.borderMedium,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.purple.withOpacity(.5),
                  blurRadius: AppSize.blurL,
                ),
              ],
            ),
            child: const Center(
              child: Icon(
                Icons.auto_awesome_sharp,
                size: AppSize.iconXXXL,
                color: AppColors.accent,
              ),
            ),
          ),
        ),

        const SizedBox(height: AppSize.spaceXL),
        const Text(
          "Tap the button to reveal your fortune!",
          style: TextStyle(
            fontSize: AppSize.fontS,
            color: AppColors.white,
            fontFamily: "PlayfairDisplay",
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
