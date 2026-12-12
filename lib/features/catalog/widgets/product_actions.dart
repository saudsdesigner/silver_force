import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/widgets/fly_to_cart.dart';
import 'package:silver_force/features/catalog/models/product.dart';
import 'package:silver_force/features/store/store_scope.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final selected = store.isFavorite(product);

    return IconButton.filled(
      tooltip: selected ? AppStrings.removeFavorite : AppStrings.addFavorite,
      style: IconButton.styleFrom(
        backgroundColor: AppColors.background.withValues(alpha: 0.7),
        foregroundColor: selected ? AppColors.red : AppColors.textPrimary,
      ),
      onPressed: () => store.toggleFavorite(product),
      icon: Icon(selected ? Icons.favorite : Icons.favorite_border),
    );
  }
}

class QuickAddButton extends StatelessWidget {
  const QuickAddButton({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final quantity = store.quantityOf(product);

    return Badge(
      isLabelVisible: quantity > 0,
      label: Text('$quantity'),
      backgroundColor: AppColors.textPrimary,
      textColor: AppColors.background,
      child: IconButton.filled(
        tooltip: AppStrings.addToCart,
        style: IconButton.styleFrom(
          backgroundColor: product.accent,
          foregroundColor: AppColors.background,
        ),
        onPressed: () {
          store.addToCart(product);
          flyToCart(context, product);
        },
        icon: const Icon(Icons.add_shopping_cart),
      ),
    );
  }
}
