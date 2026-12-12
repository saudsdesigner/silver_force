import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/utils/validators.dart';

class EmailField extends StatelessWidget {
  const EmailField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.email],
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.right,
      decoration: const InputDecoration(
        hintText: AppStrings.email,
        hintTextDirection: TextDirection.rtl,
      ),
      validator: Validators.email,
    );
  }
}
