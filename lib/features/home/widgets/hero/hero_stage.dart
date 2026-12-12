import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/core/widgets/entrance.dart';
import 'package:silver_force/core/widgets/product_cutout.dart';
import 'package:silver_force/features/catalog/models/product.dart';
import 'package:silver_force/features/catalog/widgets/product_details_sheet.dart';
import 'package:silver_force/features/home/data/hero_slides.dart';
import 'package:silver_force/features/home/widgets/hero/hero_sparks.dart';

class HeroStage extends StatefulWidget {
  const HeroStage({super.key, required this.slide, required this.wide});

  final HeroSlide slide;
  final bool wide;

  @override
  State<HeroStage> createState() => _HeroStageState();
}

class _HeroStageState extends State<HeroStage> with TickerProviderStateMixin {
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
    value: 0.5,
  );

  /// يدور الشرر والمذنّب حول القاعدة.
  late final AnimationController _energy = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );

  /// مكان الماوس فوق المنصة من -1 إلى 1.
  Offset _pointer = Offset.zero;

  void _follow(Offset position) {
    final size = context.size!;
    setState(
      () => _pointer = Offset(
        (position.dx / size.width * 2 - 1).clamp(-1, 1),
        (position.dy / size.height * 2 - 1).clamp(-1, 1),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _float.stop();
      _energy.stop();
    } else if (!_float.isAnimating) {
      _float.repeat(reverse: true);
      _energy.repeat();
    }
  }

  @override
  void dispose() {
    _float.dispose();
    _energy.dispose();
    super.dispose();
  }

  Widget _floating(Widget child, {double direction = 1}) {
    return AnimatedBuilder(
      animation: _float,
      child: child,
      builder: (context, child) => Transform.translate(
        offset: Offset(
          0,
          (Curves.easeInOut.transform(_float.value) - 0.5) * 14 * direction,
        ),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final slide = widget.slide;
    final product = slide.product;
    final accent = product.accent;

    ProductCutout cutout({Color? glow}) => ProductCutout(
      image: product.image,
      imageSize: slide.imageSize,
      outline: slide.outline,
      glow: glow,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;
        final inset = width * 0.08;

        Widget shifted(Offset tilt, double depth, Widget child) =>
            Transform.translate(offset: tilt * depth, child: child);

        Widget stage(Offset tilt) => Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: height * 0.32,
              child: shifted(
                tilt,
                -18,
                _GiantWord(word: slide.word, color: accent),
              ),
            ),
            Positioned(
              left: width * 0.04,
              right: width * 0.04,
              bottom: 0,
              height: height * 0.22,
              child: CustomPaint(painter: _PodiumPainter(accent, _energy)),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(painter: SparksPainter(accent, _energy)),
              ),
            ),
            Positioned(
              left: inset,
              right: inset,
              top: height * 0.88,
              bottom: 0,
              child: ExcludeSemantics(
                child: ShaderMask(
                  blendMode: BlendMode.dstIn,
                  shaderCallback: (bounds) => const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x55000000), Color(0x00000000)],
                    stops: [0, 0.85],
                  ).createShader(bounds),
                  // القص داخل القناع بشوي، عشان ما يطلع خط على حافته.
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: ClipRect(
                      child: OverflowBox(
                        alignment: Alignment.topCenter,
                        minHeight: height * 0.74,
                        maxHeight: height * 0.74,
                        child: Transform.flip(flipY: true, child: cutout()),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: inset,
              right: inset,
              top: height * 0.14,
              bottom: height * 0.12,
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0012)
                  ..rotateY(-tilt.dx * 0.24)
                  ..rotateX(tilt.dy * 0.12),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 650),
                  switchInCurve: Curves.easeOutBack,
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(
                      scale: Tween<double>(
                        begin: 0.86,
                        end: 1,
                      ).animate(animation),
                      child: child,
                    ),
                  ),
                  layoutBuilder: (current, previous) => Stack(
                    fit: StackFit.expand,
                    children: [...previous, ?current],
                  ),
                  child: RepaintBoundary(
                    key: ValueKey(product.id),
                    child: _floating(
                      Semantics(
                        button: true,
                        label: product.name,
                        child: GestureDetector(
                          onTap: () => showProductDetails(context, product),
                          child: MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: cutout(glow: accent),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            ..._specCards(product, tilt),
          ],
        );

        return MouseRegion(
          onHover: (event) => _follow(event.localPosition),
          onExit: (_) => setState(() => _pointer = Offset.zero),
          child: TweenAnimationBuilder<Offset>(
            tween: Tween(end: _pointer),
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeOutCubic,
            builder: (context, tilt, _) => stage(tilt),
          ),
        );
      },
    );
  }

  List<Widget> _specCards(Product product, Offset tilt) {
    final places = widget.wide
        ? const [Alignment(1, -0.3), Alignment(-1, 0.1), Alignment(0.96, 0.62)]
        : const [Alignment(1, -0.35), Alignment(-1, 0.55)];

    return [
      for (var i = 0; i < places.length && i < product.specs.length; i++)
        Align(
          alignment: places[i],
          child: Transform.translate(
            offset: tilt * 26,
            child: Entrance(
              key: ValueKey('${product.id}-$i'),
              order: i + 3,
              from: Offset(i.isEven ? 60 : -60, 0),
              child: _floating(
                _SpecCard(spec: product.specs[i], color: product.accent),
                direction: i.isEven ? -1 : 1,
              ),
            ),
          ),
        ),
    ];
  }
}

class _GiantWord extends StatelessWidget {
  const _GiantWord({required this.word, required this.color});

  final String word;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: ShaderMask(
          key: ValueKey(word),
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: 0.85),
              color.withValues(alpha: 0.15),
            ],
          ).createShader(bounds),
          child: SizedBox.expand(
            child: FittedBox(
              child: Text(
                word,
                textDirection: TextDirection.ltr,
                style: const TextStyle(
                  fontSize: 200,
                  height: 1,
                  letterSpacing: 4,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SpecCard extends StatelessWidget {
  const _SpecCard({required this.spec, required this.color});

  final Spec spec;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.background.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withValues(alpha: 0.45)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: color.withValues(alpha: 0.22),
                child: Icon(spec.icon, size: 17, color: color),
              ),
              const SizedBox(width: AppSpacing.sm),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(spec.label, style: AppText.caption),
                  Text(
                    spec.value,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.3,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PodiumPainter extends CustomPainter {
  _PodiumPainter(this.color, this.turn) : super(repaint: turn);

  final Color color;
  final Animation<double> turn;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.45);
    Rect oval(double scale) => Rect.fromCenter(
      center: center,
      width: size.width * scale,
      height: size.height * scale * 0.7,
    );

    canvas.drawOval(
      oval(0.7),
      Paint()
        ..color = color.withValues(alpha: 0.45)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24),
    );
    for (final (scale, alpha) in const [(0.78, 0.8), (1.0, 0.3)]) {
      canvas.drawOval(
        oval(scale),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = color.withValues(alpha: alpha),
      );
    }

    // مذنّبين متقابلين يلفون على الحلقة الخارجية.
    const pieces = 14;
    for (final side in const [0.0, math.pi]) {
      for (var i = 0; i < pieces; i++) {
        canvas.drawArc(
          oval(1),
          turn.value * 2 * math.pi + side + i * 0.07,
          0.08,
          false,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1 + 3 * i / pieces
            ..strokeCap = StrokeCap.round
            ..color = Colors.white.withValues(alpha: 0.9 * i / pieces),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_PodiumPainter oldDelegate) => oldDelegate.color != color;
}
