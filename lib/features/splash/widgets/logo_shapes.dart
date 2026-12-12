import 'package:material_ui/material_ui.dart';

/// قطع الشعار مرسومة بإحداثيات logo.png، عشان نحرك كل قطعة لحالها.
class LogoPiece {
  const LogoPiece(this.color, this.points, {required this.from, this.spin = 0});

  final Color color;
  final List<Offset> points;

  /// من وين تدخل القطعة، وكم تلف وهي جاية.
  final Offset from;
  final double spin;

  Path get path => Path()..addPolygon(points, true);
}

const logoSize = Size(108, 127);

const _orange = Color(0xFFF98E21);
const _cyan = Color(0xFF2BD9EF);

const logoPieces = [
  LogoPiece(
    _orange,
    [
      Offset(67.5, 0),
      Offset(83.8, 16.5),
      Offset(75, 25.6),
      Offset(66.5, 17.8),
      Offset(57.3, 26.8),
      Offset(73.8, 43.8),
      Offset(92.6, 25.4),
      Offset(100.8, 33.5),
      Offset(82.4, 52),
      Offset(107, 77.3),
      Offset(97.8, 86.5),
      Offset(40, 28),
    ],
    from: Offset(90, -70),
    spin: 0.9,
  ),
  LogoPiece(
    _cyan,
    [
      Offset(34, 37.1),
      Offset(65.5, 68.6),
      Offset(54.1, 79.6),
      Offset(30.5, 56.3),
      Offset(19.1, 67.5),
      Offset(30, 78.5),
      Offset(18.8, 89.8),
      Offset(0.6, 71),
    ],
    from: Offset(-110, -10),
    spin: -0.9,
  ),
  LogoPiece(
    _cyan,
    [
      Offset(34.5, 83.5),
      Offset(58.4, 107.5),
      Offset(70, 96),
      Offset(59.3, 85),
      Offset(70.3, 74),
      Offset(89, 92.5),
      Offset(55.5, 126.8),
      Offset(23.5, 94.3),
    ],
    from: Offset(10, 110),
    spin: 0.9,
  ),
];
