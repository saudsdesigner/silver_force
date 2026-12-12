import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/routes/app_routes.dart';
import 'package:silver_force/core/theme/app_theme.dart';
import 'package:silver_force/features/store/app_store.dart';
import 'package:silver_force/features/store/store_scope.dart';

class SilverForceApp extends StatefulWidget {
  const SilverForceApp({super.key});

  @override
  State<SilverForceApp> createState() => _SilverForceAppState();
}

class _SilverForceAppState extends State<SilverForceApp> {
  final _store = AppStore();

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // فوق MaterialApp عشان توصله كل الصفحات والنوافذ.
    return StoreScope(
      store: _store,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppStrings.appName,
        theme: AppTheme.dark,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        initialRoute: AppRoutes.splash,
        routes: AppRoutes.routes,
      ),
    );
  }
}
