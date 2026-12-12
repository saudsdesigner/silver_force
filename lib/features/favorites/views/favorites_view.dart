import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/widgets/empty_state.dart';
import 'package:silver_force/core/widgets/page_title.dart';
import 'package:silver_force/features/catalog/widgets/product_card.dart';
import 'package:silver_force/features/store/app_store.dart';
import 'package:silver_force/features/store/store_scope.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final favorites = store.favorites;

    if (favorites.isEmpty) {
      return EmptyState(
        image: AppAssets.buildStream,
        title: AppStrings.favoritesEmpty,
        subtitle: AppStrings.favoritesEmptyHint,
        action: AppStrings.browseProducts,
        onAction: () => store.openTab(AppStore.homeTab),
      );
    }

    final side = AppLayout.side(MediaQuery.sizeOf(context).width);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(side, AppSpacing.lg, side, 0),
          sliver: const SliverToBoxAdapter(
            child: PageTitle(AppStrings.favorites),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(side, 0, side, AppSpacing.xxl),
          sliver: SliverGrid.builder(
            gridDelegate: productGridDelegate,
            itemCount: favorites.length,
            itemBuilder: (context, index) => ProductCard(
              key: ValueKey(favorites[index].id),
              product: favorites[index],
            ),
          ),
        ),
      ],
    );
  }
}
