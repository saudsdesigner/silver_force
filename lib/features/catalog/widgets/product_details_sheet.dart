import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/core/widgets/fly_to_cart.dart';
import 'package:silver_force/core/widgets/price_text.dart';
import 'package:silver_force/features/catalog/models/product.dart';
import 'package:silver_force/features/catalog/widgets/product_actions.dart';
import 'package:silver_force/features/store/store_scope.dart';

void showProductDetails(BuildContext context, Product product) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: 560),
    builder: (_) => _ProductDetails(product: product),
  );
}

class _ProductDetails extends StatelessWidget {
  const _ProductDetails({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final quantity = store.quantityOf(product);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        0,
        AppSpacing.xl,
        AppSpacing.xxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  product.image,
                  height: 270,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              PositionedDirectional(
                top: 8,
                end: 8,
                child: FavoriteButton(product: product),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          const Text(AppStrings.illustrativePhoto, style: AppText.caption),
          const SizedBox(height: AppSpacing.md),
          Text(product.name, style: AppText.pageTitle),
          Text(product.category.label, style: TextStyle(color: product.accent)),
          const SizedBox(height: AppSpacing.lg),
          for (final spec in product.specs) _SpecRow(spec),
          const SizedBox(height: AppSpacing.lg),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: PriceText(
              product.price,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: product.accent,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton.icon(
            onPressed: () {
              store.addToCart(product);
              flyToCart(context, product);
            },
            style: ElevatedButton.styleFrom(backgroundColor: product.accent),
            icon: const Icon(Icons.add_shopping_cart),
            label: Text(
              quantity == 0
                  ? AppStrings.addToCart
                  : '${AppStrings.inCart} ($quantity)',
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  const _SpecRow(this.spec);

  final Spec spec;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          Icon(spec.icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: AppSpacing.md),
          Text(
            spec.label,
            style: const TextStyle(color: AppColors.textSecondary),
          ),
          const Spacer(),
          Text(spec.value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
