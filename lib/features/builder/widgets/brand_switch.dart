import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';

class BrandSwitch extends StatelessWidget {
  const BrandSwitch({
    super.key,
    required this.brands,
    required this.selected,
    required this.color,
    required this.onChanged,
  });

  final List<String> brands;
  final String selected;
  final Color color;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final brand in brands)
          ChoiceChip(
            label: Text(brand),
            selected: brand == selected,
            showCheckmark: false,
            selectedColor: color.withValues(alpha: 0.3),
            side: BorderSide(
              color: brand == selected ? color : AppColors.border,
            ),
            onSelected: (_) => onChanged(brand),
          ),
      ],
    );
  }
}
