import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// شرر ضوئي يطلع من القاعدة بلون الجهاز.
class SparksPainter extends CustomPainter {
  SparksPainter(this.color, this.time) : super(repaint: time);

  final Color color;
  final Animation<double> time;

  @override
  void paint(Canvas canvas, Size size) {
    // بذرة ثابتة عشان كل شرارة تكمل طريقها.
    final random = math.Random(11);
    final paint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5);

    for (var i = 0; i < 46; i++) {
      final lane = random.nextDouble();
      final speed = 1 + random.nextInt(2);
      final phase = (time.value * speed + random.nextDouble()) % 1;
      final sway = math.sin(phase * 2 * math.pi + i) * 10;
      final x = size.width * (0.08 + lane * 0.84) + sway;
      final y = size.height * (0.94 - phase * 0.82);
      final glow = math.sin(phase * math.pi);

      paint.color = Color.lerp(
        color,
        Colors.white,
        random.nextDouble() * 0.5,
      )!.withValues(alpha: glow * 0.85);
      canvas.drawCircle(Offset(x, y), 0.8 + random.nextDouble() * 2, paint);
    }
  }

  @override
  bool shouldRepaint(SparksPainter oldDelegate) => oldDelegate.color != color;
}
