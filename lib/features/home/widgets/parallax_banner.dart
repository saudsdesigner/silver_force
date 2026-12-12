import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';

class ParallaxBanner extends StatelessWidget {
  const ParallaxBanner({super.key, required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: wide ? 400 : 300,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Builder(
            builder: (context) => Flow(
              delegate: _ParallaxDelegate(Scrollable.of(context), context),
              children: [Image.asset(AppAssets.banner, fit: BoxFit.cover)],
            ),
          ),
          const ColoredBox(color: Color(0x800B0D11)),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppStrings.bannerTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: wide ? 68 : 40,
                      height: 1.3,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const Text(
                    AppStrings.bannerSubtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      height: 1.5,
                      color: AppColors.cyan,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ParallaxDelegate extends FlowDelegate {
  _ParallaxDelegate(this.scrollable, this.itemContext)
    : super(repaint: scrollable.position);

  /// الصورة أطول من الشريط بهذه النسبة، والزيادة هي مساحة الحركة.
  static const _overflow = 1.6;

  final ScrollableState scrollable;
  final BuildContext itemContext;

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints constraints) {
    return BoxConstraints.tightFor(
      width: constraints.maxWidth,
      height: constraints.maxHeight * _overflow,
    );
  }

  @override
  void paintChildren(FlowPaintingContext context) {
    final viewport = scrollable.context.findRenderObject()! as RenderBox;
    final box = itemContext.findRenderObject()! as RenderBox;
    final top = box.localToGlobal(Offset.zero, ancestor: viewport).dy;
    final fraction = (top / scrollable.position.viewportDimension).clamp(
      0.0,
      1.0,
    );
    final extra = context.size.height * (_overflow - 1);

    context.paintChild(
      0,
      transform: Matrix4.translationValues(0, -extra * fraction, 0),
    );
  }

  @override
  bool shouldRepaint(_ParallaxDelegate oldDelegate) =>
      oldDelegate.scrollable != scrollable;
}
