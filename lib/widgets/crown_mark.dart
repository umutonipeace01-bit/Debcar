import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

class CrownMark extends StatelessWidget {
  const CrownMark({this.size = 32, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: const _CrownPainter(),
    );
  }
}

class _CrownPainter extends CustomPainter {
  const _CrownPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 100, size.height / 100);
    final paint = Paint()
      ..color = AppColors.gold
      ..style = PaintingStyle.fill;
    final crown = Path()
      ..moveTo(8, 24)
      ..lineTo(28, 47)
      ..lineTo(43, 13)
      ..lineTo(55, 47)
      ..lineTo(78, 20)
      ..lineTo(72, 70)
      ..lineTo(18, 70)
      ..close();
    canvas.drawPath(crown, paint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(16, 75, 66, 10),
        const Radius.circular(3),
      ),
      paint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CrownPainter oldDelegate) => false;
}
