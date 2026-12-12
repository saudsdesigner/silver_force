import 'package:material_ui/material_ui.dart';
import 'package:silver_force/features/auth/views/login_view.dart';
import 'package:silver_force/features/auth/views/signup_view.dart';
import 'package:silver_force/features/shell/main_shell.dart';
import 'package:silver_force/features/splash/splash_view.dart';

abstract final class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';

  static Map<String, WidgetBuilder> get routes => {
    splash: (_) => const SplashView(),
    login: (_) => const LoginView(),
    signup: (_) => const SignupView(),
    home: (_) => const MainShell(),
  };
}
