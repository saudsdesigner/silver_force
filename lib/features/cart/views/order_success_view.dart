import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/routes/app_routes.dart';
import 'package:silver_force/features/cart/widgets/confetti_painter.dart';
import 'package:silver_force/features/cart/widgets/new_order_toast.dart';
import 'package:silver_force/features/cart/widgets/order_receipt.dart';
import 'package:silver_force/features/store/app_store.dart';
import 'package:silver_force/features/store/order.dart';
import 'package:silver_force/features/store/store_scope.dart';

class OrderSuccessView extends StatefulWidget {
  const OrderSuccessView({super.key, required this.order});

  final Order order;

  @override
  State<OrderSuccessView> createState() => _OrderSuccessViewState();
}

class _OrderSuccessViewState extends State<OrderSuccessView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _show = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  );

  late final Animation<double> _check = CurvedAnimation(
    parent: _show,
    curve: const Interval(0, 0.3, curve: Curves.elasticOut),
  );

  late final Animation<Offset> _toast =
      Tween(begin: const Offset(0, -2), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _show,
          curve: const Interval(0.3, 0.45, curve: Curves.easeOutBack),
        ),
      );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _show.value = 1;
    } else if (!_show.isAnimating && !_show.isCompleted) {
      _show.forward();
    }
  }

  @override
  void dispose() {
    _show.dispose();
    super.dispose();
  }

  void _leaveTo(int tab) {
    StoreScope.of(context).openTab(tab);
    Navigator.popUntil(context, ModalRoute.withName(AppRoutes.home));
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: ConfettiPainter(_show)),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  112,
                  AppSpacing.lg,
                  AppSpacing.xl,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: ScaleTransition(
                          scale: _check,
                          child: const CircleAvatar(
                            radius: 54,
                            backgroundColor: AppColors.green,
                            child: Icon(
                              Icons.check_rounded,
                              size: 72,
                              color: AppColors.background,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const Text(
                        AppStrings.orderReceived,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 36,
                          height: 1.3,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        '${AppStrings.orderNumber} ${order.number}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          color: AppColors.cyan,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        '${AppStrings.weWillContact} ${order.phone}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      OrderReceipt(order: order),
                      const SizedBox(height: AppSpacing.xl),
                      ElevatedButton(
                        onPressed: () => _leaveTo(AppStore.accountTab),
                        child: const Text(AppStrings.myOrders),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => _leaveTo(AppStore.homeTab),
                        child: const Text(AppStrings.continueShopping),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: SlideTransition(
                position: _toast,
                child: NewOrderToast(order: order),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
