import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/routes/app_routes.dart';
import 'package:silver_force/features/splash/widgets/logo_painter.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  static const duration = Duration(milliseconds: 3200);

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  Timer? _timer;

  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: SplashView.duration,
  );

  @override
  void initState() {
    super.initState();
    _timer = Timer(SplashView.duration, () {
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (_) => false);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _intro.value = 1;
    } else if (!_intro.isAnimating && !_intro.isCompleted) {
      _intro.forward();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _intro.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wordmark = CurvedAnimation(
      parent: _intro,
      curve: const Interval(0.5, 0.75, curve: Curves.easeOutCubic),
    );

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            radius: 0.9,
            colors: [AppColors.surface, AppColors.background],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 280,
                height: 184,
                child: CustomPaint(painter: LogoPainter(_intro)),
              ),
              const SizedBox(height: 56),
              // اسم المتجر ينكشف من النص للطرفين.
              AnimatedBuilder(
                animation: wordmark,
                builder: (context, child) => ClipRect(
                  child: Align(
                    widthFactor: wordmark.value,
                    child: Opacity(opacity: wordmark.value, child: child),
                  ),
                ),
                child: Image.asset(AppAssets.wordmark),
              ),
              const SizedBox(height: AppSpacing.xl),
              _LoadingBar(progress: _intro),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingBar extends StatelessWidget {
  const _LoadingBar({required this.progress});

  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 3,
      decoration: BoxDecoration(
        color: AppColors.border,
        borderRadius: BorderRadius.circular(2),
      ),
      alignment: AlignmentDirectional.centerStart,
      child: AnimatedBuilder(
        animation: progress,
        builder: (context, _) => FractionallySizedBox(
          widthFactor: Curves.easeInOut.transform(progress.value),
          heightFactor: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              gradient: const LinearGradient(
                colors: [AppColors.accent, AppColors.cyan],
              ),
              boxShadow: const [
                BoxShadow(color: AppColors.cyan, blurRadius: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
