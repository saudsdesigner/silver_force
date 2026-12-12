import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';

class ConfettiPainter extends CustomPainter {
  ConfettiPainter(this.progress) : super(repaint: progress);

  final Animation<double> progress;

  static const _colors = [
    AppColors.accent,
    AppColors.cyan,
    AppColors.violet,
    AppColors.green,
    AppColors.red,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.value;
    if (t == 0 || t == 1) return;

    // بذرة ثابتة عشان كل قصاصة تكمل مسارها بين الإطارات.
    final random = math.Random(7);
    final paint = Paint();

    for (var i = 0; i < 140; i++) {
      final x = random.nextDouble() * size.width;
      final speed = 0.8 + random.nextDouble() * 1.2;
      final y = -60 - random.nextDouble() * 320 + t * speed * size.height;
      final sway = math.sin(t * 14 + i) * 18;
      paint.color = _colors[i % _colors.length].withValues(alpha: 1 - t * t);

      canvas
        ..save()
        ..translate(x + sway, y)
        ..rotate(t * 10 * speed + i)
        ..drawRect(const Rect.fromLTWH(-5, -3, 10, 6), paint)
        ..restore();
    }
  }

  @override
  bool shouldRepaint(ConfettiPainter oldDelegate) => false;
}
