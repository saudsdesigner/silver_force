import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';

class HeroBackdrop extends StatelessWidget {
  const HeroBackdrop({super.key, required this.color, required this.wide});

  final Color color;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 700),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: wide
              ? const Alignment(-0.45, -0.1)
              : const Alignment(0, -0.6),
          radius: wide ? 0.95 : 1,
          colors: [
            Color.alphaBlend(
              color.withValues(alpha: 0.38),
              AppColors.background,
            ),
            AppColors.background,
          ],
        ),
      ),
      child: CustomPaint(painter: _GridPainter(color)),
    );
  }
}

class _GridPainter extends CustomPainter {
  const _GridPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final horizon = size.height * 0.68;
    final floor = Rect.fromLTRB(0, horizon, size.width, size.height);
    final paint = Paint()
      ..strokeWidth = 1
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color.withValues(alpha: 0), color.withValues(alpha: 0.22)],
      ).createShader(floor);

    canvas.save();
    canvas.clipRect(floor);
    for (var i = -10; i <= 10; i++) {
      canvas.drawLine(
        Offset(size.width / 2 + i * size.width * 0.02, horizon),
        Offset(size.width / 2 + i * size.width * 0.16, size.height),
        paint,
      );
    }
    for (var y = 6.0; horizon + y < size.height; y *= 1.45) {
      canvas.drawLine(
        Offset(0, horizon + y),
        Offset(size.width, horizon + y),
        paint,
      );
    }
    canvas.restore();

    final fade = Rect.fromLTRB(0, size.height - 90, size.width, size.height);
    canvas.drawRect(
      fade,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x000B0D11), AppColors.background],
        ).createShader(fade),
    );
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => oldDelegate.color != color;
}
