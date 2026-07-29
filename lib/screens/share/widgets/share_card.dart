import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/widgets/fortune_divider.dart';

class ShareCard extends StatelessWidget {
  const ShareCard({super.key, required this.fortune});

  final String fortune;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white, width: 0.7),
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
        borderRadius: BorderRadius.circular(28),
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
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        children: [
          const FortuneDivider(),

          const Spacer(),

          Text(
            fortune,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              height: 1.5,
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
          colors: [Color(0xff1D1242), Color(0xff28175A), Color(0xff160B34)],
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
          colors: [Colors.purple.withOpacity(.18), Colors.transparent],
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
          colors: [Colors.deepPurple.withOpacity(.2), Colors.transparent],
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
      child: Icon(icon, size: size, color: Colors.white24),
    );
  }
}

class _Stars extends StatelessWidget {
  const _Stars();

  @override
  Widget build(BuildContext context) {
    return const Stack(
      children: [
        _Sparkle(top: 80, left: 40, icon: Icons.auto_awesome, size: 18),
        _Sparkle(top: 100, right: 60, icon: Icons.star_border, size: 8),
        _Sparkle(
          top: 150,
          right: 150,
          icon: Icons.auto_awesome_outlined,
          size: 20,
        ),
        _Sparkle(top: 180, right: 60, icon: Icons.star, size: 8),
        _Sparkle(bottom: 180, left: 60, icon: Icons.star, size: 8),
        _Sparkle(bottom: 80, right: 80, icon: Icons.auto_awesome, size: 18),
        _Sparkle(bottom: 100, left: 60, icon: Icons.star_border, size: 8),
        _Sparkle(
          bottom: 150,
          right: 150,
          icon: Icons.auto_awesome_outlined,
          size: 20,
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
              fontSize: 60,
              color: Colors.white.withOpacity(.15),
            ),
          ),
        ),
        Positioned(
          bottom: 20,
          right: 20,
          child: Text(
            "❞",
            style: TextStyle(
              fontSize: 60,
              color: Colors.white.withOpacity(.15),
            ),
          ),
        ),
      ],
    );
  }
}
