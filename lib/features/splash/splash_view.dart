import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/routes/app_routes.dart';
import 'package:silver_force/core/widgets/photo_backdrop.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  static const duration = Duration(seconds: 2);

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(SplashView.duration, () {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (_) => false);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PhotoBackdrop(
        image: AppAssets.authBackground,
        child: SafeArea(
          child: Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutBack,
              builder: (context, t, child) => Opacity(
                opacity: t.clamp(0, 1),
                child: Transform.scale(scale: 0.7 + 0.3 * t, child: child),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    AppAssets.logo,
                    width: 180,
                    height: 180,
                    filterQuality: FilterQuality.medium,
                  ),
                  const SizedBox(height: 32),
                  Image.asset(AppAssets.wordmark),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
