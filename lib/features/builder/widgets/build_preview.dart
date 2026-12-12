import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/features/builder/data/build_parts.dart';

class BuildPreview extends StatelessWidget {
  const BuildPreview({
    super.key,
    required this.option,
    required this.height,
    required this.cpu,
    required this.gpu,
    required this.ram,
  });

  final CaseOption option;
  final double height;
  final Part cpu;
  final Part gpu;
  final Part ram;

  @override
  Widget build(BuildContext context) {
    // مؤشر مقارنة من 100، مو قياس أداء حقيقي.
    final scores = [
      (AppStrings.scoreGaming, gpu.score * 6.5 + cpu.score * 3.5),
      (
        AppStrings.scoreDesign,
        cpu.score * 4.5 + gpu.score * 3 + ram.score * 2.5,
      ),
      (
        AppStrings.scoreStreaming,
        cpu.score * 5 + gpu.score * 3 + ram.score * 2.0,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: option.color, width: 2),
            boxShadow: [
              BoxShadow(
                color: option.color.withValues(alpha: 0.45),
                blurRadius: 40,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 450),
              child: Image.asset(
                option.image,
                key: ValueKey(option.image),
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        for (final (label, value) in scores)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Row(
              children: [
                SizedBox(width: 72, child: Text(label)),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(end: value / 100),
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeOutCubic,
                      builder: (context, v, _) => LinearProgressIndicator(
                        value: v,
                        minHeight: 10,
                        color: option.color,
                        backgroundColor: AppColors.surfaceHigh,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        const Text(AppStrings.scoreNote, style: AppText.caption),
      ],
    );
  }
}
