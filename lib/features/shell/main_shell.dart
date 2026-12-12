import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/widgets/fly_to_cart.dart';
import 'package:silver_force/core/widgets/refresh_tap.dart';
import 'package:silver_force/features/account/views/account_view.dart';
import 'package:silver_force/features/auth/widgets/sign_in_button.dart';
import 'package:silver_force/features/cart/views/cart_view.dart';
import 'package:silver_force/features/favorites/views/favorites_view.dart';
import 'package:silver_force/features/home/views/home_view.dart';
import 'package:silver_force/features/store/app_store.dart';
import 'package:silver_force/features/store/store_scope.dart';

/// بترتيب ثوابت التبويبات في [AppStore].
const _destinations = [
  (AppStrings.home, Icons.home_outlined),
  (AppStrings.cart, Icons.shopping_cart_outlined),
  (AppStrings.favorites, Icons.favorite_border),
  (AppStrings.account, Icons.person_outline),
];

Widget _tabIcon(AppStore store, int index) {
  final count = switch (index) {
    AppStore.cartTab => store.cartCount,
    AppStore.favoritesTab => store.favorites.length,
    _ => 0,
  };
  final icon = Badge(
    isLabelVisible: count > 0,
    label: Text('$count'),
    backgroundColor: AppColors.accent,
    textColor: AppColors.onAccent,
    child: Icon(_destinations[index].$2),
  );
  if (index != AppStore.cartTab) return icon;

  return CartAnchor(
    child: TweenAnimationBuilder<double>(
      key: ValueKey(count),
      tween: Tween(begin: count > 0 ? 1.6 : 1, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Curves.elasticOut,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: icon,
    ),
  );
}

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final wide = MediaQuery.sizeOf(context).width >= AppLayout.wideBreakpoint;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (wide) const _TopBar(),
            Expanded(
              child: IndexedStack(
                index: store.tab,
                children: const [
                  HomeView(),
                  CartView(),
                  FavoritesView(),
                  AccountView(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: wide
          ? null
          : BottomNavigationBar(
              currentIndex: store.tab,
              onTap: store.openTab,
              items: [
                for (var i = 0; i < _destinations.length; i++)
                  BottomNavigationBarItem(
                    icon: _tabIcon(store, i),
                    label: _destinations[i].$1,
                  ),
              ],
            ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppLayout.side(MediaQuery.sizeOf(context).width),
        vertical: AppSpacing.md,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          RefreshTap(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.md,
              children: [
                Image.asset(AppAssets.logo, width: 34, height: 34),
                const Text(
                  AppStrings.appName,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const Spacer(),
          for (var i = 0; i < _destinations.length; i++)
            TextButton.icon(
              onPressed: () => store.openTab(i),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.all(AppSpacing.md),
                foregroundColor: i == store.tab
                    ? AppColors.accent
                    : AppColors.textSecondary,
              ),
              icon: _tabIcon(store, i),
              label: Text(_destinations[i].$1),
            ),
          const SizedBox(width: AppSpacing.sm),
          const SignInButton(),
        ],
      ),
    );
  }
}
