import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/features/catalog/data/sample_products.dart';
import 'package:silver_force/features/catalog/models/product.dart';

class HeroStats extends StatelessWidget {
  const HeroStats({super.key});

  @override
  Widget build(BuildContext context) {
    final accessories = sampleProducts
        .where((product) => product.category == ProductCategory.accessories)
        .length;
    final stats = [
      (sampleProducts.length - accessories, AppStrings.heroStatBuilds),
      (accessories, AppStrings.heroStatAccessories),
      (sampleBundles.length, AppStrings.heroStatBundles),
    ];

    return Wrap(
      spacing: AppSpacing.xxl,
      runSpacing: AppSpacing.md,
      children: [
        for (final (value, label) in stats)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$value',
                style: const TextStyle(
                  fontSize: 26,
                  height: 1.2,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(label, style: AppText.caption),
            ],
          ),
      ],
    );
  }
}
