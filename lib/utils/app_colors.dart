
import 'package:flutter/material.dart';

class AppColors {
  // Main colors
  static const Color primary = Color(0xFF719582);
  static const Color background = Color(0xFFFAF8F1);
  static const Color surface = Color(0xFFFFFFFF);

  // Accent colors
  static const Color accent = Color(0xFFF3C5BC);
  static const Color lightGreen = Color(0xFFE6EEE5);

  // Text colors
  static const Color textPrimary = Color(0xFF29352E);
  static const Color textSecondary = Color(0xFF777F78);

  // Other colors
  static const Color border = Color(0xFFE5E5DD);
  static const Color success = Color(0xFF719582);
}
const Color kDeepGreen = Color(0xFF4E7A5F);

/// Soft leaf in the top-right corner and waves at the bottom.
class LeafBackground extends StatelessWidget {
  final Widget child;

  const LeafBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(painter: _WavePainter()),
        ),
        Positioned(
          top: 4,
          right: -6,
          child: IgnorePointer(
            child: Transform.rotate(
              angle: 0.5,
              child: Icon(
                Icons.eco,
                size: 110,
                color: AppColors.primary.withValues(alpha: 0.35),
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final back = Paint()
      ..color = AppColors.lightGreen.withValues(alpha: 0.9);
    final front = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.2);

    final w = size.width;
    final h = size.height;

    final backPath = Path()
      ..moveTo(0, h * 0.93)
      ..quadraticBezierTo(w * 0.25, h * 0.87, w * 0.5, h * 0.94)
      ..quadraticBezierTo(w * 0.8, h * 1.01, w, h * 0.91)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    final frontPath = Path()
      ..moveTo(0, h * 0.97)
      ..quadraticBezierTo(w * 0.2, h * 0.93, w * 0.4, h * 0.985)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(backPath, back);
    canvas.drawPath(frontPath, front);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
