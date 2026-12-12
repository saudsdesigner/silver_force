import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/widgets/fly_to_cart.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/core/widgets/price_text.dart';
import 'package:silver_force/features/catalog/data/sample_products.dart';
import 'package:silver_force/features/catalog/models/product.dart';
import 'package:silver_force/features/catalog/widgets/product_details_sheet.dart';
import 'package:silver_force/features/store/store_scope.dart';

class BundlesSection extends StatelessWidget {
  const BundlesSection({super.key, required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    final cards = [
      for (final bundle in sampleBundles) _BundleCard(bundle: bundle),
    ];

    if (!wide) {
      return Column(spacing: AppSpacing.md, children: cards);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.md,
      children: [for (final card in cards) Expanded(child: card)],
    );
  }
}

class _BundleCard extends StatelessWidget {
  const _BundleCard({required this.bundle});

  final Bundle bundle;

  @override
  Widget build(BuildContext context) {
    final products = bundle.products;
    final total = products.fold(0, (sum, product) => sum + product.price);

    Widget photo(Product product) => GestureDetector(
      onTap: () => showProductDetails(context, product),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          product.image,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: bundle.color.withValues(alpha: 0.6)),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.alphaBlend(
              bundle.color.withValues(alpha: 0.22),
              AppColors.surface,
            ),
            AppColors.surface,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 190,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 3, child: photo(products.first)),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      for (final (index, product) in products.skip(1).indexed)
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(top: index == 0 ? 0 : 8),
                            child: photo(product),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(bundle.name, style: AppText.cardTitle.copyWith(fontSize: 22)),
          const SizedBox(height: AppSpacing.sm),
          for (final product in products)
            Row(
              children: [
                Icon(Icons.check, size: 16, color: bundle.color),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.subtitle,
                  ),
                ),
              ],
            ),
          const SizedBox(height: AppSpacing.md),
          PriceText(
            total,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: bundle.color,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () {
                final store = StoreScope.of(context);
                products.forEach(store.addToCart);
                flyToCart(context, products.first);
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(content: Text(AppStrings.bundleAdded)),
                  );
              },
              style: ElevatedButton.styleFrom(backgroundColor: bundle.color),
              child: const Text(AppStrings.addBundle),
            ),
          ),
        ],
      ),
    );
  }
}
