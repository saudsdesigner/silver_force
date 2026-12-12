import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/core/widgets/empty_state.dart';
import 'package:silver_force/core/widgets/page_title.dart';
import 'package:silver_force/core/widgets/price_text.dart';
import 'package:silver_force/features/cart/views/checkout_view.dart';
import 'package:silver_force/features/store/app_store.dart';
import 'package:silver_force/features/store/order.dart';
import 'package:silver_force/features/store/store_scope.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final items = store.cartItems;

    if (items.isEmpty) {
      return EmptyState(
        image: AppAssets.buildPro,
        title: AppStrings.cartEmpty,
        subtitle: AppStrings.cartEmptyHint,
        action: AppStrings.browseProducts,
        onAction: () => store.openTab(AppStore.homeTab),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            const PageTitle(AppStrings.cart),
            for (final item in items)
              _CartTile(key: ValueKey(item.product.id), item: item),
            _Summary(total: store.cartTotal),
          ],
        ),
      ),
    );
  }
}

class _CartTile extends StatelessWidget {
  const _CartTile({super.key, required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final product = item.product;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              product.image,
              width: 96,
              height: 96,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, style: AppText.cardTitle),
                const SizedBox(height: AppSpacing.xs),
                PriceText(
                  item.total,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: product.accent,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.surfaceHigh,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: AppStrings.decrease,
                        onPressed: () =>
                            store.setQuantity(product, item.quantity - 1),
                        icon: const Icon(Icons.remove),
                      ),
                      ConstrainedBox(
                        constraints: const BoxConstraints(minWidth: 28),
                        child: Text(
                          '${item.quantity}',
                          textAlign: TextAlign.center,
                          style: AppText.cardTitle,
                        ),
                      ),
                      IconButton(
                        tooltip: AppStrings.increase,
                        onPressed: () => store.addToCart(product),
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: AppStrings.remove,
            onPressed: () => store.setQuantity(product, 0),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.total});

  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Text(AppStrings.total, style: TextStyle(fontSize: 18)),
              const Spacer(),
              PriceText(
                total,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const CheckoutView()),
            ),
            child: const Text(AppStrings.checkout),
          ),
        ],
      ),
    );
  }
}
