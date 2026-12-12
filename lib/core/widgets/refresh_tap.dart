import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/routes/app_routes.dart';
import 'package:silver_force/features/store/app_store.dart';
import 'package:silver_force/features/store/store_scope.dart';

/// الضغط على الشعار يعيد تحميل المتجر من البداية، والسلة والحساب يبقون.
class RefreshTap extends StatelessWidget {
  const RefreshTap({super.key, required this.child});

  final Widget child;

  void _refresh(BuildContext context) {
    StoreScope.of(context).openTab(AppStore.homeTab);
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.splash, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: AppStrings.refresh,
      child: InkWell(
        onTap: () => _refresh(context),
        borderRadius: BorderRadius.circular(12),
        child: child,
      ),
    );
  }
}
