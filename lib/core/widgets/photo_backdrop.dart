import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';

class PhotoBackdrop extends StatelessWidget {
  const PhotoBackdrop({super.key, required this.image, required this.child});

  final String image;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(image, fit: BoxFit.cover),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.background.withValues(alpha: 0.55),
                AppColors.background.withValues(alpha: 0.92),
              ],
            ),
          ),
        ),
        child,
      ],
    );
  }
}
