import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/features/catalog/models/product.dart';

class HeroThumbnail extends StatelessWidget {
  const HeroThumbnail({
    super.key,
    required this.product,
    required this.progress,
    required this.selected,
    required this.autoPlay,
    required this.onTap,
  });

  final Product product;
  final Animation<double> progress;
  final bool selected;
  final bool autoPlay;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: product.name,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          width: 80,
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 60,
                width: 80,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                ),
                foregroundDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: selected ? null : const Color(0x800B0D11),
                  border: Border.all(
                    width: selected ? 2 : 1,
                    color: selected ? product.accent : AppColors.border,
                  ),
                ),
                child: Image.asset(product.image, fit: BoxFit.cover),
              ),
              const SizedBox(height: AppSpacing.sm),
              AnimatedBuilder(
                animation: progress,
                builder: (context, _) => LinearProgressIndicator(
                  value: !selected
                      ? 0
                      : autoPlay
                      ? progress.value
                      : 1,
                  minHeight: 3,
                  color: product.accent,
                  backgroundColor: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
