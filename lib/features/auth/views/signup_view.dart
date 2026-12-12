import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/routes/app_routes.dart';
import 'package:silver_force/core/utils/validators.dart';
import 'package:silver_force/features/auth/widgets/auth_layout.dart';
import 'package:silver_force/features/auth/widgets/email_field.dart';
import 'package:silver_force/features/auth/widgets/password_field.dart';
import 'package:silver_force/features/store/store_scope.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    // TODO: اربط إنشاء الحساب بالسيرفر.
    StoreScope.of(
      context,
    ).signIn(email: _emailController.text, name: _nameController.text);
    Navigator.popUntil(context, ModalRoute.withName(AppRoutes.home));
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: AppStrings.welcome,
      formKey: _formKey,
      children: [
        TextFormField(
          controller: _nameController,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          decoration: const InputDecoration(hintText: AppStrings.name),
          validator: Validators.name,
        ),
        const SizedBox(height: AppSpacing.lg),
        EmailField(controller: _emailController),
        const SizedBox(height: AppSpacing.lg),
        PasswordField(
          controller: _passwordController,
          hint: AppStrings.password,
          validator: Validators.newPassword,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: AppSpacing.lg),
        PasswordField(
          controller: _confirmController,
          hint: AppStrings.confirmPassword,
          validator: (value) =>
              Validators.confirmPassword(value, _passwordController.text),
          onSubmitted: _submit,
        ),
        const SizedBox(height: AppSpacing.xl),
        ElevatedButton(
          onPressed: _submit,
          child: const Text(AppStrings.signup),
        ),
        const SizedBox(height: AppSpacing.md),
        TextButton(
          onPressed: () =>
              Navigator.pushReplacementNamed(context, AppRoutes.login),
          style: TextButton.styleFrom(foregroundColor: Colors.white),
          child: const Text(AppStrings.haveAccount),
        ),
      ],
    );
  }
}
