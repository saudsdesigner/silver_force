import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/routes/app_routes.dart';
import 'package:silver_force/core/utils/validators.dart';
import 'package:silver_force/features/auth/widgets/auth_layout.dart';
import 'package:silver_force/features/auth/widgets/email_field.dart';
import 'package:silver_force/features/auth/widgets/password_field.dart';
import 'package:silver_force/features/store/store_scope.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    // TODO: اربط تسجيل الدخول بالسيرفر. حالياً أي بيانات بصيغة صحيحة تدخل.
    StoreScope.of(context).signIn(email: _emailController.text);
    Navigator.popUntil(context, ModalRoute.withName(AppRoutes.home));
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: AppStrings.appName,
      formKey: _formKey,
      children: [
        EmailField(controller: _emailController),
        const SizedBox(height: AppSpacing.lg),
        PasswordField(
          controller: _passwordController,
          hint: AppStrings.password,
          validator: Validators.password,
          onSubmitted: _submit,
        ),
        const SizedBox(height: AppSpacing.xl),
        ElevatedButton(onPressed: _submit, child: const Text(AppStrings.login)),
        const SizedBox(height: AppSpacing.md),
        TextButton(
          onPressed: () =>
              Navigator.pushReplacementNamed(context, AppRoutes.signup),
          style: TextButton.styleFrom(foregroundColor: Colors.white),
          child: const Text(AppStrings.noAccount),
        ),
      ],
    );
  }
}
