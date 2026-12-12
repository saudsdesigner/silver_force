import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:silver_force/features/splash/widgets/logo_shapes.dart';

/// حركة الشعار: القطع ترسم حدودها وتتجمع، ثم تنفجر هالة ويمر عليها لمعان.
class LogoPainter extends CustomPainter {
  LogoPainter(this.time) : super(repaint: time);

  final Animation<double> time;

  double _part(double begin, double end, [Curve curve = Curves.linear]) =>
      curve.transform(((time.value - begin) / (end - begin)).clamp(0, 1));

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.height / logoSize.height;
    canvas
      ..translate((size.width - logoSize.width * scale) / 2, 0)
      ..scale(scale);
    final center = logoSize.center(Offset.zero);

    _paintOrbit(canvas, center);
    _paintBurst(canvas, center);

    final draw = _part(0, 0.34, Curves.easeInOut);
    final fill = _part(0.28, 0.44);
    // نبضة ضوء لحظة ما تركب القطع.
    final flash = math.sin(_part(0.38, 0.62) * math.pi);

    for (var i = 0; i < logoPieces.length; i++) {
      final piece = logoPieces[i];
      final away =
          1 - _part(i * 0.04, 0.4 + i * 0.03, const Cubic(0.3, 1.25, 0.4, 1));
      final path = piece.path;
      final middle = path.getBounds().center;

      canvas.save();
      canvas.translate(
        middle.dx + piece.from.dx * away,
        middle.dy + piece.from.dy * away,
      );
      canvas.rotate(piece.spin * away);
      canvas.translate(-middle.dx, -middle.dy);

      if (fill > 0) {
        canvas
          ..drawPath(
            path,
            Paint()
              ..color = piece.color.withValues(
                alpha: fill * (0.45 + 0.45 * flash),
              )
              ..maskFilter = MaskFilter.blur(BlurStyle.normal, 7 + 9 * flash),
          )
          ..drawPath(
            path,
            Paint()..color = piece.color.withValues(alpha: fill),
          );
      }

      final metric = path.computeMetrics().first;
      canvas.drawPath(
        metric.extractPath(0, metric.length * draw),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4
          ..strokeJoin = StrokeJoin.round
          ..color = Color.lerp(Colors.white, piece.color, fill)!,
      );
      canvas.restore();
    }

    _paintShine(canvas);
  }

  void _paintShine(Canvas canvas) {
    final sweep = _part(0.55, 0.82, Curves.easeInOut);
    if (sweep == 0 || sweep == 1) return;

    final shape = Path();
    for (final piece in logoPieces) {
      shape.addPath(piece.path, Offset.zero);
    }
    final x = -50 + sweep * (logoSize.width + 100);
    final band = Rect.fromLTWH(x - 22, -20, 44, logoSize.height + 40);

    canvas
      ..save()
      ..clipPath(shape)
      ..skew(-0.35, 0)
      ..translate(24, 0)
      ..drawRect(
        band,
        Paint()
          ..shader = const LinearGradient(
            colors: [Color(0x00FFFFFF), Color(0xE6FFFFFF), Color(0x00FFFFFF)],
          ).createShader(band),
      )
      ..restore();
  }

  void _paintBurst(Canvas canvas, Offset center) {
    final burst = _part(0.38, 0.72, Curves.easeOutCubic);
    if (burst == 0 || burst == 1) return;
    final fade = 1 - burst;

    canvas.drawCircle(
      center,
      40 + burst * 120,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.5 + 4 * fade
        ..color = logoPieces.first.color.withValues(alpha: fade * 0.8),
    );

    // بذرة ثابتة عشان كل شرارة تمشي بنفس اتجاهها بين الإطارات.
    final random = math.Random(5);
    for (var i = 0; i < 34; i++) {
      final angle = random.nextDouble() * math.pi * 2;
      final reach = 60 + random.nextDouble() * 100;
      final direction = Offset(math.cos(angle), math.sin(angle));
      final head = center + direction * (30 + burst * reach);
      canvas.drawLine(
        head - direction * 12 * fade,
        head,
        Paint()
          ..strokeWidth = 1.6
          ..strokeCap = StrokeCap.round
          ..color = logoPieces[i % 2].color.withValues(alpha: fade),
      );
    }
  }

  void _paintOrbit(Canvas canvas, Offset center) {
    final shown = _part(0.45, 0.7);
    if (shown == 0) return;

    for (final (radius, turn, piece) in [
      (82.0, 1.0, logoPieces[0]),
      (94.0, -0.7, logoPieces[1]),
    ]) {
      final rect = Rect.fromCircle(center: center, radius: radius);
      final start = time.value * turn * math.pi * 3;
      canvas
        ..drawCircle(
          center,
          radius,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.6
            ..color = Colors.white.withValues(alpha: 0.07 * shown),
        )
        ..drawArc(
          rect,
          start,
          math.pi * 0.55,
          false,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.6
            ..strokeCap = StrokeCap.round
            ..color = piece.color.withValues(alpha: 0.9 * shown),
        );
    }
  }

  @override
  bool shouldRepaint(LogoPainter oldDelegate) => false;
}
