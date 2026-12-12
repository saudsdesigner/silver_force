import 'package:material_ui/material_ui.dart';

class ProductCutout extends StatelessWidget {
  const ProductCutout({
    super.key,
    required this.image,
    required this.imageSize,
    required this.outline,
    this.glow,
  });

  final String image;
  final Size imageSize;

  /// نقاط حدود المنتج بإحداثيات الصورة الأصلية.
  final List<Offset> outline;
  final Color? glow;

  @override
  Widget build(BuildContext context) {
    final bounds = (Path()..addPolygon(outline, true)).getBounds();
    final local = [for (final point in outline) point - bounds.topLeft];
    final color = glow;

    return FittedBox(
      alignment: Alignment.bottomCenter,
      child: SizedBox.fromSize(
        size: bounds.size,
        child: CustomPaint(
          painter: color == null ? null : _GlowPainter(local, color),
          child: ClipPath(
            clipper: _OutlineClipper(local),
            child: Stack(
              children: [
                Positioned(
                  left: -bounds.left,
                  top: -bounds.top,
                  width: imageSize.width,
                  height: imageSize.height,
                  child: Image.asset(
                    image,
                    fit: BoxFit.fill,
                    filterQuality: FilterQuality.medium,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OutlineClipper extends CustomClipper<Path> {
  const _OutlineClipper(this.points);

  final List<Offset> points;

  @override
  Path getClip(Size size) => Path()..addPolygon(points, true);

  @override
  bool shouldReclip(_OutlineClipper oldClipper) => oldClipper.points != points;
}

class _GlowPainter extends CustomPainter {
  const _GlowPainter(this.points, this.color);

  final List<Offset> points;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      Path()..addPolygon(points, true),
      Paint()
        ..color = color.withValues(alpha: 0.6)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 34),
    );
  }

  @override
  bool shouldRepaint(_GlowPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.points != points;
}
