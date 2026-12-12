import 'package:material_ui/material_ui.dart';

/// رمز الريال السعودي الرسمي (البنك المركزي السعودي)، ومصدره في CREDITS.md.
/// المسار منقول كما هو من ملف SVG، فلا تعدّل نسبه.
const _width = 1124.14;
const _height = 1256.39;

final _symbol = Path()
  ..moveTo(699.62, 1113.02)
  ..lineTo(699.62, 1113.02)
  ..cubicTo(679.56, 1157.5, 666.3, 1205.77, 661.22, 1256.39)
  ..lineTo(1085.73, 1166.15)
  ..cubicTo(1105.79, 1121.68, 1119.04, 1073.4, 1124.13, 1022.78)
  ..lineTo(699.62, 1113.02)
  ..close()
  ..moveTo(1085.73, 895.8)
  ..cubicTo(1105.79, 851.33, 1119.05, 803.05, 1124.13, 752.43)
  ..lineTo(793.45, 822.76)
  ..lineTo(793.45, 687.56)
  ..lineTo(1085.72, 625.45)
  ..cubicTo(1105.78, 580.98, 1119.04, 532.7, 1124.12, 482.08)
  ..lineTo(793.44, 552.35)
  ..lineTo(793.44, 66.13)
  ..cubicTo(742.77, 94.58, 697.77, 132.45, 661.19, 177.12)
  ..lineTo(661.19, 580.47)
  ..lineTo(528.94, 608.58)
  ..lineTo(528.94, 0)
  ..cubicTo(478.27, 28.44, 433.27, 66.32, 396.69, 110.99)
  ..lineTo(396.69, 636.68)
  ..lineTo(100.78, 699.56)
  ..cubicTo(80.72, 744.03, 67.45, 792.31, 62.36, 842.93)
  ..lineTo(396.69, 771.88)
  ..lineTo(396.69, 942.14)
  ..lineTo(38.39, 1018.28)
  ..cubicTo(18.33, 1062.75, 5.07, 1111.03, -0.01, 1161.65)
  ..lineTo(375.03, 1081.95)
  ..cubicTo(405.56, 1075.6, 431.8, 1057.55, 448.86, 1032.71)
  ..lineTo(517.64, 930.74)
  ..lineTo(517.64, 930.72)
  ..cubicTo(524.78, 920.17, 528.94, 907.45, 528.94, 893.75)
  ..lineTo(528.94, 743.77)
  ..lineTo(661.19, 715.66)
  ..lineTo(661.19, 986.06)
  ..lineTo(1085.72, 895.78)
  ..close();

class RiyalSymbol extends StatelessWidget {
  const RiyalSymbol({super.key, required this.height, required this.color});

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(height * _width / _height, height),
      painter: _RiyalPainter(color),
    );
  }
}

class _RiyalPainter extends CustomPainter {
  const _RiyalPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / _width, size.height / _height);
    canvas.drawPath(_symbol, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_RiyalPainter oldDelegate) => oldDelegate.color != color;
}
