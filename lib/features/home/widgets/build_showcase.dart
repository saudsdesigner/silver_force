import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/core/widgets/drag_scroll_behavior.dart';
import 'package:silver_force/core/widgets/price_text.dart';
import 'package:silver_force/features/catalog/models/product.dart';
import 'package:silver_force/features/catalog/widgets/product_details_sheet.dart';
import 'package:silver_force/features/home/widgets/section_title.dart';

class BuildShowcase extends StatefulWidget {
  const BuildShowcase({
    super.key,
    required this.products,
    required this.wide,
    required this.sidePadding,
  });

  final List<Product> products;
  final bool wide;
  final double sidePadding;

  @override
  State<BuildShowcase> createState() => _BuildShowcaseState();
}

class _BuildShowcaseState extends State<BuildShowcase> {
  int _current = 1;

  late final PageController _pages = PageController(
    viewportFraction: widget.wide ? 0.34 : 0.76,
    initialPage: _current,
  );

  void _goTo(int page) {
    _pages.animateToPage(
      page.clamp(0, widget.products.length - 1),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selected = widget.products[_current];

    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.background,
            Color.alphaBlend(
              selected.accent.withValues(alpha: 0.24),
              AppColors.background,
            ),
            AppColors.background,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: widget.sidePadding),
            child: const SectionTitle(
              title: AppStrings.showcaseTitle,
              subtitle: AppStrings.showcaseSubtitle,
            ),
          ),
          SizedBox(
            height: 540,
            child: Stack(
              children: [
                _GiantName(pc: selected),
                Positioned.fill(top: 80, child: _buildPages()),
                if (widget.wide) ...[
                  _Arrow(
                    start: true,
                    onPressed: _current == 0 ? null : () => _goTo(_current - 1),
                  ),
                  _Arrow(
                    start: false,
                    onPressed: _current == widget.products.length - 1
                        ? null
                        : () => _goTo(_current + 1),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPages() {
    return ScrollConfiguration(
      behavior: const DragScrollBehavior(),
      child: PageView.builder(
        controller: _pages,
        itemCount: widget.products.length,
        onPageChanged: (page) => setState(() => _current = page),
        itemBuilder: (context, index) {
          final pc = widget.products[index];
          return AnimatedBuilder(
            animation: _pages,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              child: _ShowcaseCard(
                pc: pc,
                selected: index == _current,
                onTap: () => index == _current
                    ? showProductDetails(context, pc)
                    : _goTo(index),
              ),
            ),
            builder: (context, child) {
              final page = _pages.position.haveDimensions
                  ? _pages.page!
                  : _current.toDouble();
              final offset = (page - index).clamp(-1.0, 1.0);
              final distance = offset.abs();

              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0012)
                  ..rotateY(offset * 0.45),
                child: Transform.scale(
                  scale: 1 - distance * 0.14,
                  child: Opacity(opacity: 1 - distance * 0.45, child: child),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _GiantName extends StatelessWidget {
  const _GiantName({required this.pc});

  final Product pc;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: AppSpacing.lg,
      right: AppSpacing.lg,
      height: 170,
      child: ExcludeSemantics(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 450),
          child: FittedBox(
            key: ValueKey(pc.name),
            child: Text(
              pc.name,
              style: TextStyle(
                fontSize: 160,
                fontWeight: FontWeight.w900,
                color: pc.accent.withValues(alpha: 0.28),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ShowcaseCard extends StatelessWidget {
  const _ShowcaseCard({
    required this.pc,
    required this.selected,
    required this.onTap,
  });

  final Product pc;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(28);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          if (selected)
            BoxShadow(color: pc.accent.withValues(alpha: 0.45), blurRadius: 40),
        ],
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: selected ? pc.accent : AppColors.border,
          width: selected ? 2 : 1,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(pc.image, fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.center,
                colors: [AppColors.background, Colors.transparent],
              ),
            ),
          ),
          PositionedDirectional(
            top: AppSpacing.lg,
            end: AppSpacing.lg,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: selected ? 1 : 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final spec in pc.specs.take(3))
                    _SpecChip(spec.icon, spec.value, pc.accent),
                ],
              ),
            ),
          ),
          Positioned(
            left: AppSpacing.lg,
            right: AppSpacing.lg,
            bottom: AppSpacing.lg,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pc.name, style: AppText.pageTitle),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: PriceText(
                          pc.price,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: pc.accent,
                          ),
                        ),
                      ),
                    ),
                    if (selected) const Text(AppStrings.details),
                  ],
                ),
              ],
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(onTap: onTap),
          ),
        ],
      ),
    );
  }
}

class _SpecChip extends StatelessWidget {
  const _SpecChip(this.icon, this.text, this.color);

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: AppSpacing.sm),
          Text(text, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class _Arrow extends StatelessWidget {
  const _Arrow({required this.start, required this.onPressed});

  final bool start;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      start: start ? 24 : null,
      end: start ? null : 24,
      top: 280,
      child: IconButton.filledTonal(
        tooltip: start ? AppStrings.previous : AppStrings.next,
        iconSize: 30,
        onPressed: onPressed,
        icon: Icon(start ? Icons.chevron_left : Icons.chevron_right),
      ),
    );
  }
}
