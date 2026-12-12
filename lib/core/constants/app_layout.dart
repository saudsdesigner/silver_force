import 'dart:math' as math;

abstract final class AppLayout {
  /// من هذا العرض وفوق يظهر شريط علوي بدل السفلي.
  static const double wideBreakpoint = 800;
  static const double maxContentWidth = 1100;

  /// هامش الصفحة من الجنب. كل الأقسام والشريط العلوي يبدؤون من نفس الخط.
  static double side(double screenWidth) =>
      math.max(AppSpacing.lg, (screenWidth - maxContentWidth) / 2);
}

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;

  static const double md = 12;

  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  static double section(double screenWidth) =>
      screenWidth >= AppLayout.wideBreakpoint ? 56 : 40;
}
