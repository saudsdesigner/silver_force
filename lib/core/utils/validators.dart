import 'package:silver_force/core/constants/app_strings.dart';

abstract final class Validators {
  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String latinDigits(String value) => value.replaceAllMapped(
    RegExp('[\u0660-\u0669]'),
    (m) => '${m[0]!.codeUnitAt(0) - 0x0660}',
  );

  static String? phone(String? value) =>
      RegExp(r'^05\d{8}$').hasMatch(latinDigits((value ?? '').trim()))
      ? null
      : AppStrings.phoneInvalid;

  static String? city(String? value) =>
      (value ?? '').trim().isEmpty ? AppStrings.cityRequired : null;

  static String? name(String? value) =>
      (value ?? '').trim().isEmpty ? AppStrings.nameRequired : null;

  static String? email(String? value) =>
      _emailPattern.hasMatch((value ?? '').trim())
      ? null
      : AppStrings.emailInvalid;

  /// لتسجيل الدخول: يكفي أن الحقل غير فاضي.
  static String? password(String? value) =>
      (value ?? '').isEmpty ? AppStrings.passwordRequired : null;

  static String? newPassword(String? value) =>
      (value ?? '').length < 6 ? AppStrings.passwordTooShort : null;

  static String? confirmPassword(String? value, String password) =>
      value == password ? null : AppStrings.passwordMismatch;
}
