import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';

class CategorySelector extends StatelessWidget {
  const CategorySelector({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> categories;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (var i = 0; i < categories.length; i++)
          ChoiceChip(
            label: Text(categories[i]),
            labelStyle: TextStyle(
              color: i == selectedIndex
                  ? AppColors.onAccent
                  : AppColors.textPrimary,
            ),
            selected: i == selectedIndex,
            selectedColor: AppColors.accent,
            backgroundColor: AppColors.surfaceHigh,
            side: const BorderSide(color: AppColors.border),
            showCheckmark: false,
            onSelected: (_) => onSelected(i),
          ),
      ],
    );
  }
}
