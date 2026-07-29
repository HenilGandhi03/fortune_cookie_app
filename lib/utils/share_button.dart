import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fortune_cookie_app/utils/app_colors.dart';
import 'package:fortune_cookie_app/utils/app_size.dart';

class ShareButton extends StatelessWidget {
  const ShareButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap == null
          ? null
          : () {
              HapticFeedback.lightImpact();
              onTap!();
            },
      child: Column(
        children: [
          Container(
            width: AppSize.shareButtonSize,
            height: AppSize.shareButtonSize,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(AppSize.radiusM),
            ),
            child: Center(
              child: FaIcon(icon, color: AppColors.white, size: AppSize.iconXL),
            ),
          ),
          const SizedBox(height: AppSize.spaceXS),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: AppSize.fontXS,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
