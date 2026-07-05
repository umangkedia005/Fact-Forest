import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class BubbleProgressRing extends StatelessWidget {
  final double progress; // between 0.0 and 1.0
  final double size;
  final double strokeWidth;
  final Color activeColor;

  const BubbleProgressRing({
    Key? key,
    required this.progress,
    this.size = 64.0,
    this.strokeWidth = 8.0,
    this.activeColor = AppColors.biology,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _BubbleProgressPainter(
          progress: progress,
          strokeWidth: strokeWidth,
          activeColor: activeColor,
        ),
      ),
    );
  }
}

class _BubbleProgressPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color activeColor;

  _BubbleProgressPainter({
    required this.progress,
    required this.strokeWidth,
    required this.activeColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double radius = min(size.width, size.height) / 2 - strokeWidth;
    final Offset center = Offset(size.width / 2, size.height / 2);

    // 1. Draw outer black border for the path (creates the comic book outline)
    final Paint borderPaint = Paint()
      ..color = AppColors.charcoalBorder
      ..strokeWidth = strokeWidth + 4.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, borderPaint);

    // 2. Draw grey inner background path
    final Paint backgroundPaint = Paint()
      ..color = AppColors.greyCard
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // 3. Draw active progress segment with border
    if (progress > 0) {
      final double sweepAngle = 2 * pi * progress;
      
      // Draw progress border
      final Paint progressBorderPaint = Paint()
        ..color = AppColors.charcoalBorder
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -pi / 2,
        sweepAngle,
        false,
        progressBorderPaint,
      );

      // Draw progress inner fill
      final Paint progressFillPaint = Paint()
        ..color = activeColor
        ..strokeWidth = strokeWidth - 2.0
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -pi / 2,
        sweepAngle,
        false,
        progressFillPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BubbleProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
