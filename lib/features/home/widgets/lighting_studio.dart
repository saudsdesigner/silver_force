import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/widgets/pc_illustration.dart';

class LightingStudio extends StatefulWidget {
  const LightingStudio({super.key});

  @override
  State<LightingStudio> createState() => _LightingStudioState();
}

class _LightingStudioState extends State<LightingStudio> {
  static const _colors = [
    (AppStrings.orange, AppColors.accent),
    (AppStrings.cyan, AppColors.cyan),
    (AppStrings.violet, AppColors.violet),
    (AppStrings.green, AppColors.green),
    (AppStrings.red, AppColors.red),
  ];

  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final color = _colors[_selected].$2;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
        gradient: RadialGradient(
          radius: 0.9,
          colors: [color.withValues(alpha: 0.18), AppColors.surface],
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 300, child: PcIllustration(accent: color)),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.lg,
            children: [
              for (var i = 0; i < _colors.length; i++)
                _ColorDot(
                  label: _colors[i].$1,
                  color: _colors[i].$2,
                  selected: i == _selected,
                  onTap: () => setState(() => _selected = i),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  const _ColorDot({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: Tooltip(
        message: label,
        child: InkResponse(
          onTap: onTap,
          radius: 24,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 40,
            height: 40,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                width: 2,
                color: selected ? color : Colors.transparent,
              ),
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(shape: BoxShape.circle, color: color),
            ),
          ),
        ),
      ),
    );
  }
}
