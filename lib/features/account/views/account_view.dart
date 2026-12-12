import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/routes/app_routes.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/core/widgets/price_text.dart';
import 'package:silver_force/features/store/order.dart';
import 'package:silver_force/features/store/store_scope.dart';

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    final orders = store.orders;
    final name = store.name ?? AppStrings.guest;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            _ProfileHeader(name: name, email: store.email),
            if (!store.isSignedIn) ...[
              const SizedBox(height: AppSpacing.md),
              const _GuestActions(),
            ],
            const SizedBox(height: AppSpacing.md),
            Row(
              spacing: AppSpacing.md,
              children: [
                _Stat(AppStrings.orders, orders.length, AppColors.accent),
                _Stat(
                  AppStrings.favorites,
                  store.favorites.length,
                  AppColors.red,
                ),
                _Stat(AppStrings.cart, store.cartCount, AppColors.cyan),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            const Text(AppStrings.myOrders, style: AppText.sectionTitle),
            const SizedBox(height: AppSpacing.md),
            if (orders.isEmpty)
              const Text(AppStrings.noOrders, style: AppText.subtitle),
            for (final order in orders) _OrderTile(order: order),
            if (store.isSignedIn) ...[
              const SizedBox(height: AppSpacing.md),
              OutlinedButton.icon(
                onPressed: store.signOut,
                icon: const Icon(Icons.logout),
                label: const Text(AppStrings.logout),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _GuestActions extends StatelessWidget {
  const _GuestActions();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(AppStrings.guestHint, style: AppText.subtitle),
          const SizedBox(height: AppSpacing.md),
          Row(
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.login),
                  child: const Text(AppStrings.login),
                ),
              ),
              Expanded(
                child: OutlinedButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.signup),
                  child: const Text(AppStrings.signup),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.name, required this.email});

  final String name;
  final String? email;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: AssetImage(AppAssets.banner),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Color(0x990B0D11), BlendMode.darken),
        ),
      ),
      padding: const EdgeInsets.all(AppSpacing.lg),
      alignment: AlignmentDirectional.bottomStart,
      child: Row(
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: AppColors.accent,
            child: Text(
              name.characters.first.toUpperCase(),
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: AppColors.onAccent,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (email != null)
                  Text(email!, textDirection: TextDirection.ltr),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value, this.color);

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        color: AppColors.surface,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
          child: Column(
            children: [
              Text(
                '$value',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: color,
                ),
              ),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderTile extends StatelessWidget {
  const _OrderTile({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final date = order.createdAt;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(order.number, style: AppText.cardTitle),
              const SizedBox(width: AppSpacing.md),
              Text(
                '${date.year}/${date.month}/${date.day}',
                textDirection: TextDirection.ltr,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              const Spacer(),
              const Icon(Icons.check_circle, size: 18, color: AppColors.green),
              const SizedBox(width: 4),
              const Text(
                AppStrings.statusReceived,
                style: TextStyle(color: AppColors.green),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final item in order.items)
                      Badge(
                        isLabelVisible: item.quantity > 1,
                        label: Text('${item.quantity}'),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            item.product.image,
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              PriceText(
                order.total,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
