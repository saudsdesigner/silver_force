import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/theme/app_text.dart';

class StepTitle extends StatelessWidget {
  const StepTitle(this.icon, this.label, {super.key, this.first = false});

  final bool first;

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: first ? 0 : AppSpacing.xl,
        bottom: AppSpacing.md,
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textSecondary),
          const SizedBox(width: AppSpacing.sm),
          Text(label, style: AppText.cardTitle),
        ],
      ),
    );
  }
}

class OptionGrid extends StatelessWidget {
  const OptionGrid({super.key, required this.count, required this.builder});

  final int count;
  final Widget Function(int index) builder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = count <= 4 && constraints.maxWidth >= 440 ? count : 2;
        final width =
            (constraints.maxWidth - AppSpacing.md * (columns - 1)) / columns;

        return Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: [
            for (var i = 0; i < count; i++)
              SizedBox(width: width.floorToDouble(), child: builder(i)),
          ],
        );
      },
    );
  }
}
