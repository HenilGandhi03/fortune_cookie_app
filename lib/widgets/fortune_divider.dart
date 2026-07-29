import 'package:flutter/material.dart';
import 'package:fortune_cookie_app/utils/app_colors.dart';
import 'package:fortune_cookie_app/utils/app_size.dart';

class FortuneDivider extends StatelessWidget {
  const FortuneDivider({super.key});

  static const _lineSize = Size(50, AppSize.iconL);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(size: _lineSize, painter: LinePainter()),
        const SizedBox(width: AppSize.spaceXL),
        const Icon(
          Icons.auto_awesome,
          size: AppSize.iconL,
          color: AppColors.accent,
        ),
        const SizedBox(width: AppSize.spaceXL),
        CustomPaint(size: _lineSize, painter: LinePainter()),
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
