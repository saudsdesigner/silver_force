import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/features/catalog/models/product.dart';

class CompatibilityCard extends StatelessWidget {
  const CompatibilityCard({super.key, required this.specs});

  final List<Spec> specs;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.green.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            children: [
              Icon(Icons.verified_outlined, color: AppColors.green),
              SizedBox(width: AppSpacing.sm),
              Text(AppStrings.compatTitle, style: AppText.cardTitle),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          for (final spec in specs)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                children: [
                  Icon(spec.icon, size: 20, color: AppColors.textSecondary),
                  const SizedBox(width: AppSpacing.sm),
                  Text(spec.label),
                  const Spacer(),
                  Text(
                    spec.value,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          const Text(AppStrings.compatNote, style: AppText.caption),
        ],
      ),
    );
  }
}
