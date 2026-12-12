import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';

class PcIllustration extends StatefulWidget {
  const PcIllustration({super.key, required this.accent});

  final Color accent;

  @override
  State<PcIllustration> createState() => _PcIllustrationState();
}

class _PcIllustrationState extends State<PcIllustration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _spin.stop();
    } else if (!_spin.isAnimating) {
      _spin.repeat();
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: _PcPainter.width / _PcPainter.height,
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(end: widget.accent),
        duration: const Duration(milliseconds: 400),
        builder: (context, color, _) =>
            CustomPaint(painter: _PcPainter(color ?? widget.accent, _spin)),
      ),
    );
  }
}

class _PcPainter extends CustomPainter {
  _PcPainter(this.accent, this.spin) : super(repaint: spin);

  static const double width = 300;
  static const double height = 320;

  final Color accent;
  final Animation<double> spin;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / width, size.height / height);

    _floorGlow(canvas);
    _case(canvas);
    _motherboard(canvas);
    _cooler(canvas);
    _memory(canvas);
    _graphicsCard(canvas);
    _glassReflection(canvas);

    for (final y in const [62.0, 142.0, 222.0]) {
      _fan(canvas, Offset(241, y), 29);
    }
  }

  Paint _fill(Color color) => Paint()..color = color;

  Paint _stroke(Color color, double strokeWidth) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = strokeWidth;

  Paint _glow(Color color, double blur) => Paint()
    ..color = color
    ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur);

  RRect _box(double l, double t, double w, double h, [double r = 4]) =>
      RRect.fromLTRBR(l, t, l + w, t + h, Radius.circular(r));

  void _floorGlow(Canvas canvas) {
    canvas.drawOval(
      const Rect.fromLTWH(30, 290, 240, 24),
      _glow(accent.withValues(alpha: 0.55), 14),
    );
  }

  void _case(Canvas canvas) {
    final body = _box(30, 10, 240, 288, 14);
    canvas.drawRRect(body, _fill(AppColors.surfaceHigh));
    canvas.drawRRect(body, _stroke(AppColors.border, 2));
    canvas.drawRRect(_box(42, 22, 160, 240, 8), _fill(AppColors.background));
    canvas.drawRRect(_box(42, 270, 216, 16), _fill(AppColors.surface));
    canvas.drawRRect(_box(52, 298, 30, 8), _fill(AppColors.border));
    canvas.drawRRect(_box(218, 298, 30, 8), _fill(AppColors.border));
  }

  void _motherboard(Canvas canvas) {
    canvas.drawRRect(_box(56, 36, 132, 140), _fill(AppColors.surface));
    final trace = _stroke(accent.withValues(alpha: 0.25), 1);
    for (var i = 0; i < 5; i++) {
      final y = 140.0 + i * 7;
      canvas.drawLine(Offset(64, y), Offset(118 + i * 8, y), trace);
    }
  }

  void _cooler(Canvas canvas) => _fan(canvas, const Offset(104, 90), 33);

  void _memory(Canvas canvas) {
    for (var i = 0; i < 4; i++) {
      final x = 148.0 + i * 9;
      canvas.drawRRect(_box(x, 54, 5, 72, 2), _fill(AppColors.border));
      final color = i.isEven ? accent : AppColors.textPrimary;
      canvas.drawRRect(_box(x, 54, 5, 16, 2), _glow(color, 4));
      canvas.drawRRect(_box(x, 54, 5, 16, 2), _fill(color));
    }
  }

  void _graphicsCard(Canvas canvas) {
    canvas.drawRRect(_box(50, 186, 146, 36, 6), _fill(AppColors.surfaceHigh));
    canvas.drawRRect(_box(60, 214, 126, 3), _glow(accent, 5));
    canvas.drawRRect(_box(60, 214, 126, 3), _fill(accent));
    _fan(canvas, const Offset(86, 201), 12);
    _fan(canvas, const Offset(122, 201), 12);
    canvas.drawRRect(_box(42, 232, 160, 30), _fill(AppColors.surface));
  }

  void _glassReflection(Canvas canvas) {
    final path = Path()
      ..moveTo(60, 22)
      ..lineTo(106, 22)
      ..lineTo(56, 262)
      ..lineTo(42, 262)
      ..lineTo(42, 108)
      ..close();
    canvas.drawPath(path, _fill(Colors.white.withValues(alpha: 0.04)));
  }

  void _fan(Canvas canvas, Offset center, double radius) {
    canvas.drawCircle(center, radius, _fill(AppColors.background));
    canvas.drawCircle(
      center,
      radius - 2,
      _stroke(accent.withValues(alpha: 0.8), 4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    canvas.drawCircle(center, radius - 2, _stroke(accent, 2));

    final angle = spin.value * math.pi * 2;
    final blade = _stroke(AppColors.textSecondary.withValues(alpha: 0.7), 3)
      ..strokeCap = StrokeCap.round;
    final reach = Rect.fromCircle(center: center, radius: radius * 0.45);
    for (var i = 0; i < 7; i++) {
      canvas.drawArc(reach, angle + i * math.pi * 2 / 7, 0.55, false, blade);
    }
    canvas.drawCircle(center, radius * 0.16, _fill(accent));
  }

  @override
  bool shouldRepaint(_PcPainter oldDelegate) => oldDelegate.accent != accent;
}
