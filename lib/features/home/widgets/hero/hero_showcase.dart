import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/widgets/entrance.dart';
import 'package:silver_force/features/catalog/models/product.dart';
import 'package:silver_force/features/catalog/widgets/product_details_sheet.dart';
import 'package:silver_force/features/home/data/hero_slides.dart';
import 'package:silver_force/features/home/widgets/hero/hero_backdrop.dart';
import 'package:silver_force/features/home/widgets/hero/hero_headline.dart';
import 'package:silver_force/features/home/widgets/hero/hero_price_card.dart';
import 'package:silver_force/features/home/widgets/hero/hero_stage.dart';
import 'package:silver_force/features/home/widgets/hero/hero_stats.dart';
import 'package:silver_force/features/home/widgets/hero/hero_thumbnail.dart';

class HeroShowcase extends StatefulWidget {
  const HeroShowcase({
    super.key,
    required this.wide,
    required this.sidePadding,
    required this.onBrowse,
    this.header,
  });

  final bool wide;
  final double sidePadding;
  final VoidCallback onBrowse;

  final Widget? header;

  @override
  State<HeroShowcase> createState() => _HeroShowcaseState();
}

class _HeroShowcaseState extends State<HeroShowcase>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progress =
      AnimationController(vsync: this, duration: const Duration(seconds: 6))
        ..addStatusListener((status) {
          if (status == AnimationStatus.completed) _step(1);
        });

  int _index = 0;
  bool _autoPlay = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final slide in heroSlides) {
      precacheImage(AssetImage(slide.product.image), context);
    }
    _autoPlay = !MediaQuery.disableAnimationsOf(context);
    if (!_autoPlay) {
      _progress.stop();
    } else if (!_progress.isAnimating) {
      _progress.forward();
    }
  }

  void _show(int index) {
    setState(() => _index = index);
    if (_autoPlay) _progress.forward(from: 0);
  }

  void _step(int delta) => _show((_index + delta) % heroSlides.length);

  /// يوقف التبديل والمؤشر فوق الأزرار، عشان ما يتغير المنتج وقت الضغط.
  void _pause(bool paused) {
    if (!_autoPlay) return;
    paused ? _progress.stop() : _progress.forward();
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = heroSlides[_index];
    final product = slide.product;
    final accent = product.accent;

    final stage = GestureDetector(
      onHorizontalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;
        if (velocity != 0) _step(velocity > 0 ? 1 : -1);
      },
      child: HeroStage(slide: slide, wide: widget.wide),
    );

    return Stack(
      children: [
        Positioned.fill(
          child: HeroBackdrop(color: accent, wide: widget.wide),
        ),
        if (widget.wide)
          SizedBox(
            height: math.max(
              620,
              math.min(MediaQuery.sizeOf(context).height * 0.86, 780),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: widget.sidePadding),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: 5,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _info(slide, product),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xl),
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.xxl,
                      ),
                      child: stage,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          Padding(
            padding: EdgeInsets.all(widget.sidePadding),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ?widget.header,
                const SizedBox(height: AppSpacing.lg),
                SizedBox(height: 340, child: stage),
                const SizedBox(height: AppSpacing.lg),
                ..._info(slide, product),
              ],
            ),
          ),
      ],
    );
  }

  List<Widget> _info(HeroSlide slide, Product product) {
    final accent = product.accent;
    final screenWidth = MediaQuery.sizeOf(context).width;

    final items = [
      HeroEyebrow(color: accent),
      const SizedBox(height: AppSpacing.md),
      HeroTitle(
        title: slide.title,
        size: widget.wide
            ? math.max(40, math.min(screenWidth * 0.054, 68))
            : 40,
      ),
      const SizedBox(height: AppSpacing.sm),
      const Text(
        AppStrings.heroSubtitle,
        style: TextStyle(fontSize: 16, height: 1.5),
      ),
      const SizedBox(height: AppSpacing.xl),
      MouseRegion(
        onEnter: (_) => _pause(true),
        onExit: (_) => _pause(false),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HeroPriceCard(product: product),
              const SizedBox(height: AppSpacing.lg),
              Row(
                spacing: AppSpacing.md,
                children: [
                  Expanded(
                    flex: 3,
                    child: ElevatedButton(
                      onPressed: widget.onBrowse,
                      style: ElevatedButton.styleFrom(backgroundColor: accent),
                      child: const Text(AppStrings.browseBuilds),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: OutlinedButton(
                      onPressed: () => showProductDetails(context, product),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.textPrimary,
                        side: BorderSide(color: accent.withValues(alpha: 0.6)),
                      ),
                      child: const Text(AppStrings.details),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: AppSpacing.xl),
      Row(
        spacing: AppSpacing.md,
        children: [
          for (var i = 0; i < heroSlides.length; i++)
            HeroThumbnail(
              product: heroSlides[i].product,
              progress: _progress,
              selected: i == _index,
              autoPlay: _autoPlay,
              onTap: () => _show(i),
            ),
        ],
      ),
      const SizedBox(height: AppSpacing.xl),
      const HeroStats(),
    ];

    // المسافات ما تحتاج حركة، فنرتب العناصر الظاهرة بس.
    var order = 0;
    return [
      for (final item in items)
        if (item is SizedBox) item else Entrance(order: order++, child: item),
    ];
  }
}
