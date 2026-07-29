import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/utils/app_colors.dart';

class FortuneDivider extends StatelessWidget {
  const FortuneDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(size: const Size(50, 25), painter: LinePainter()),
        const SizedBox(width: 20),
        const Icon(Icons.auto_awesome, size: 25, color: AppColors.accent),
        const SizedBox(width: 20),
        CustomPaint(size: const Size(50, 25), painter: LinePainter()),
      ],
    );
  }
}

class LinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.accent
      ..strokeWidth = 1;

    // Draw a line
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
