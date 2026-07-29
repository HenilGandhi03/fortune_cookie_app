import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/utils/app_colors.dart';
import 'package:fortune_cookie_app/utils/app_size.dart';
import 'package:fortune_cookie_app/widgets/fortune_divider.dart';

class ShareCard extends StatelessWidget {
  const ShareCard({super.key, required this.fortune});

  final String fortune;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.radiusL),
        border: Border.all(color: AppColors.white, width: AppSize.borderThin),
      ),
      child: Stack(
        children: [
          const _Background(),
          _Content(fortune: fortune),
        ],
      ),
    );
  }
}

class _Background extends StatelessWidget {
  const _Background();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSize.radiusL),
        child: Stack(
          children: const [
            _LinearGradient(),
            _TopGlow(),
            _BottomGlow(),
            _Stars(),
            _Quotes(),
          ],
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.fortune});

  final String fortune;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSize.spaceXXL,
        vertical: AppSize.spaceXXXL,
      ),
      child: Column(
        children: [
          const FortuneDivider(),

          const Spacer(),

          Text(
            fortune,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: AppSize.fontXXXL,
              height: AppSize.lineHeightRelaxed,
              fontWeight: FontWeight.w600,
              fontFamily: "PlayfairDisplay",
            ),
          ),

          const Spacer(),

          const FortuneDivider(),
        ],
      ),
    );
  }
}

class _LinearGradient extends StatelessWidget {
  const _LinearGradient();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.shareGradientStart,
            AppColors.shareGradientMid,
            AppColors.shareGradientEnd,
          ],
        ),
      ),
    );
  }
}

class _TopGlow extends StatelessWidget {
  const _TopGlow();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0, -.6),
          radius: 1.6,
          colors: [AppColors.purple.withOpacity(.18), AppColors.transparent],
        ),
      ),
    );
  }
}

class _BottomGlow extends StatelessWidget {
  const _BottomGlow();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(1, 1),
          radius: 1.4,
          colors: [AppColors.deepPurple.withOpacity(.2), AppColors.transparent],
        ),
      ),
    );
  }
}

class _Sparkle extends StatelessWidget {
  const _Sparkle({
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.icon,
    required this.size,
  });

  final double? bottom;
  final double? top;
  final double? left;
  final double? right;
  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: bottom,
      top: top,
      left: left,
      right: right,
      child: Icon(icon, size: size, color: AppColors.grey),
    );
  }
}

class _Stars extends StatelessWidget {
  const _Stars();

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        _Sparkle(
          top: 80,
          left: 40,
          icon: Icons.auto_awesome,
          size: AppSize.iconS,
        ),
        _Sparkle(
          top: 100,
          right: 60,
          icon: Icons.star_border,
          size: AppSize.iconXS,
        ),
        _Sparkle(
          top: 150,
          right: 150,
          icon: Icons.auto_awesome_outlined,
          size: AppSize.iconM,
        ),
        _Sparkle(top: 180, right: 60, icon: Icons.star, size: AppSize.iconXS),
        _Sparkle(bottom: 180, left: 60, icon: Icons.star, size: AppSize.iconXS),
        _Sparkle(
          bottom: 80,
          right: 80,
          icon: Icons.auto_awesome,
          size: AppSize.iconS,
        ),
        _Sparkle(
          bottom: 100,
          left: 60,
          icon: Icons.star_border,
          size: AppSize.iconXS,
        ),
        _Sparkle(
          bottom: 150,
          right: 150,
          icon: Icons.auto_awesome_outlined,
          size: AppSize.iconM,
        ),
      ],
    );
  }
}

class _Quotes extends StatelessWidget {
  const _Quotes();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 20,
          left: 20,
          child: Text(
            "❝",
            style: TextStyle(
              fontSize: AppSize.fontHero,
              color: AppColors.white.withOpacity(.15),
            ),
          ),
        ),
        Positioned(
          bottom: 20,
          right: 20,
          child: Text(
            "❞",
            style: TextStyle(
              fontSize: AppSize.fontHero,
              color: AppColors.white.withOpacity(.15),
            ),
          ),
        ),
      ],
    );
  }
}
