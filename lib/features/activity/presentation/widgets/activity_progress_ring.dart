import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class ActivityProgressRing extends StatelessWidget {
  const ActivityProgressRing({
    super.key,
    required this.progress,
    required this.label,
    this.size = 104,
  });
  final double progress;
  final String label;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.w,
      height: size.w,
      child: CustomPaint(
        painter: _ActivityRingPainter(progress: progress),
        child: Center(
          child: Text(label, style: AppTextStyles.h2.copyWith(fontSize: 20.sp)),
        ),
      ),
    );
  }
}

class _ActivityRingPainter extends CustomPainter {
  const _ActivityRingPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 6;
    final background = Paint()
      ..color = const Color(0xFFEAF6EC)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke;
    final foreground = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, radius, background);
    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress.clamp(0.0, 1.0),
        false,
        foreground,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ActivityRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
