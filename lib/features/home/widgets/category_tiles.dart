import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/features/catalog/data/sample_products.dart';
import 'package:silver_force/features/catalog/models/product.dart';

class CategoryTiles extends StatelessWidget {
  const CategoryTiles({
    super.key,
    required this.wide,
    required this.onSelected,
  });

  final bool wide;
  final ValueChanged<ProductCategory> onSelected;

  static final _images = {
    ProductCategory.gaming: AppAssets.gallery[3],
    ProductCategory.design: AppAssets.categoryDesign,
    ProductCategory.streaming: AppAssets.product('mic'),
    ProductCategory.accessories: AppAssets.product('keyboard'),
  };

  static const _colors = {
    ProductCategory.gaming: AppColors.violet,
    ProductCategory.design: AppColors.red,
    ProductCategory.streaming: AppColors.green,
    ProductCategory.accessories: AppColors.cyan,
  };

  @override
  Widget build(BuildContext context) {
    final tiles = [
      for (final category in ProductCategory.values)
        _Tile(
          category: category,
          image: _images[category]!,
          color: _colors[category]!,
          count: sampleProducts.where((p) => p.category == category).length,
          onTap: () => onSelected(category),
        ),
    ];

    Widget row(List<Widget> children, double height) => SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [for (final child in children) Expanded(child: child)],
      ),
    );

    return wide
        ? row(tiles, 340)
        : Column(
            spacing: AppSpacing.md,
            children: [
              row(tiles.sublist(0, 2), 220),
              row(tiles.sublist(2), 220),
            ],
          );
  }
}

class _Tile extends StatefulWidget {
  const _Tile({
    required this.category,
    required this.image,
    required this.color,
    required this.count,
    required this.onTap,
  });

  final ProductCategory category;
  final String image;
  final Color color;
  final int count;
  final VoidCallback onTap;

  @override
  State<_Tile> createState() => _TileState();
}

class _TileState extends State<_Tile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(22);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: radius),
      foregroundDecoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(
          color: _hovered ? widget.color : AppColors.border,
          width: _hovered ? 2 : 1,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedScale(
            scale: _hovered ? 1.1 : 1,
            duration: const Duration(milliseconds: 400),
            child: Image.asset(widget.image, fit: BoxFit.cover),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Color.alphaBlend(
                    widget.color.withValues(alpha: 0.35),
                    AppColors.background,
                  ),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.category.label, style: AppText.pageTitle),
                Text(
                  '${widget.count} ${AppStrings.productsUnit}',
                  style: TextStyle(color: widget.color),
                ),
              ],
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onTap,
              onHover: (value) => setState(() => _hovered = value),
            ),
          ),
        ],
      ),
    );
  }
}
