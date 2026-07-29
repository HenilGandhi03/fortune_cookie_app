import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/utils/app_colors.dart';
import 'package:fortune_cookie_app/utils/app_size.dart';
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
            color: AppColors.cardCream,
            borderRadius: BorderRadius.circular(AppSize.radiusXL),
            border: Border.all(
              color: AppColors.accent,
              width: AppSize.borderThick,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: AppSize.spaceS),
              FortuneDivider(),

              Padding(
                padding: const EdgeInsets.all(AppSize.spaceXS),
                child: Text(
                  fortune,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: AppSize.fontXXL,
                    height: AppSize.lineHeightRelaxed,
                    color: AppColors.navBar,
                    fontWeight: FontWeight.w600,
                    fontFamily: "PlayfairDisplay",
                  ),
                ),
              ),

              FortuneDivider(),
              const SizedBox(height: AppSize.spaceS),
            ],
          ),
        ),

        Positioned(
          right: AppSize.spaceL,

          child: IconButton(
            icon: const Icon(Icons.share, color: AppColors.accent),
            onPressed: shareFortune,
          ),
        ),
      ],
    );
  }
}
