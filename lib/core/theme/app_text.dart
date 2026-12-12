import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';

abstract final class AppText {
  static const pageTitle = TextStyle(
    fontSize: 28,
    height: 1.3,
    fontWeight: FontWeight.w900,
  );

  static const sectionTitle = TextStyle(
    fontSize: 26,
    height: 1.3,
    fontWeight: FontWeight.w900,
  );

  static const cardTitle = TextStyle(
    fontSize: 18,
    height: 1.3,
    fontWeight: FontWeight.w800,
  );

  static const subtitle = TextStyle(
    fontSize: 15,
    height: 1.5,
    color: AppColors.textSecondary,
  );

  static const caption = TextStyle(
    fontSize: 13,
    height: 1.5,
    color: AppColors.textSecondary,
  );
}
