import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/features/builder/data/build_parts.dart';
import 'package:silver_force/features/builder/views/builder_view.dart';

class BuilderBanner extends StatelessWidget {
  const BuilderBanner({super.key, required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    final text = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.builderTitle,
          style: TextStyle(
            fontSize: wide ? 44 : 30,
            height: 1.3,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        const Text(AppStrings.builderSubtitle, style: AppText.subtitle),
        const SizedBox(height: AppSpacing.xl),
        ElevatedButton.icon(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const BuilderView()),
          ),
          style: ElevatedButton.styleFrom(minimumSize: const Size(200, 52)),
          icon: const Icon(Icons.construction),
          label: const Text(AppStrings.builderStart),
        ),
      ],
    );

    final photos = SizedBox(
      height: wide ? 260 : 170,
      child: Row(
        children: [
          for (final (index, option) in caseOptions.indexed)
            Expanded(
              child: Transform.translate(
                offset: Offset(0, index.isEven ? -10 : 10),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: option.color, width: 2),
                    image: DecorationImage(
                      image: AssetImage(option.image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );

    return Container(
      padding: EdgeInsets.all(wide ? AppSpacing.xxl : AppSpacing.lg),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
        gradient: const LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [Color(0xFF2A1D4D), AppColors.surface, Color(0xFF0F2E38)],
        ),
      ),
      child: wide
          ? Row(
              children: [
                Expanded(child: text),
                const SizedBox(width: AppSpacing.xl),
                Expanded(child: photos),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                photos,
                const SizedBox(height: AppSpacing.xl),
                text,
              ],
            ),
    );
  }
}
