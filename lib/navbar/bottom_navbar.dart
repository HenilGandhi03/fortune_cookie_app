import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/utils/app_colors.dart';
import 'package:fortune_cookie_app/utils/app_size.dart';
import 'package:fortune_cookie_app/utils/context_extensions.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * AppSize.navBarHeightFactor,
      margin: const EdgeInsets.fromLTRB(
        AppSize.spaceL,
        AppSize.spaceS,
        AppSize.spaceL,
        AppSize.spaceL,
      ),
      decoration: BoxDecoration(
        color: AppColors.navBar,
        borderRadius: BorderRadius.circular(AppSize.radiusM),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _NavItem(
            index: 0,
            icon: Icons.home_filled,
            text: "Home",
            currentIndex: currentIndex,
            onTap: onTap,
          ),
          _NavItem(
            index: 1,
            icon: Icons.list_sharp,
            text: "All Fortunes",
            currentIndex: currentIndex,
            onTap: onTap,
          ),
          _NavItem(
            index: 2,
            icon: Icons.favorite_border,
            text: "Favorites",
            currentIndex: currentIndex,
            onTap: onTap,
          ),
          _NavItem(
            index: 3,
            icon: Icons.share_outlined,
            text: "Share",
            currentIndex: currentIndex,
            onTap: onTap,
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.index,
    required this.icon,
    required this.text,
    required this.currentIndex,
    required this.onTap,
  });

  final int index;
  final IconData icon;
  final String text;
  final int currentIndex;
  final ValueChanged<int> onTap;

  bool get isSelected => index == currentIndex;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppSize.radiusS),
      onTap: () => onTap(index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSize.spaceM),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? AppColors.accent : AppColors.white),
            const SizedBox(height: AppSize.spaceXXS),
            Text(
              text,
              style: TextStyle(
                color: isSelected ? AppColors.accent : AppColors.white,
                fontSize: AppSize.fontXS,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
