import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/theme/app_text.dart';

class PageTitle extends StatelessWidget {
  const PageTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm, bottom: AppSpacing.lg),
      child: Text(title, style: AppText.pageTitle),
    );
  }
}
