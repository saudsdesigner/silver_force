import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/core/widgets/price_text.dart';
import 'package:silver_force/features/catalog/models/product.dart';
import 'package:silver_force/features/catalog/widgets/product_actions.dart';

class HeroPriceCard extends StatelessWidget {
  const HeroPriceCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: product.accent.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.cardTitle,
                ),
                const SizedBox(height: AppSpacing.xs),
                AnimatedPriceText(
                  product.price,
                  style: TextStyle(
                    fontSize: 28,
                    height: 1.2,
                    fontWeight: FontWeight.w900,
                    color: product.accent,
                  ),
                ),
              ],
            ),
          ),
          FavoriteButton(key: ValueKey('fav-${product.id}'), product: product),
          const SizedBox(width: AppSpacing.sm),
          QuickAddButton(key: ValueKey('add-${product.id}'), product: product),
        ],
      ),
    );
  }
}
