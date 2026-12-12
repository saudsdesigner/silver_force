import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/theme/app_text.dart';
import 'package:silver_force/core/widgets/price_text.dart';
import 'package:silver_force/features/builder/data/build_parts.dart';
import 'package:silver_force/features/builder/widgets/build_preview.dart';
import 'package:silver_force/features/builder/widgets/option_cards.dart';
import 'package:silver_force/features/builder/widgets/step_layout.dart';
import 'package:silver_force/features/catalog/models/product.dart';
import 'package:silver_force/features/store/app_store.dart';
import 'package:silver_force/features/store/store_scope.dart';

class BuilderView extends StatefulWidget {
  const BuilderView({super.key});

  @override
  State<BuilderView> createState() => _BuilderViewState();
}

class _BuilderViewState extends State<BuilderView> {
  final _selected = [for (final step in partSteps) step.initial];
  int _case = 0;

  Part _part(PartStep step) => step.parts[_selected[partSteps.indexOf(step)]];

  CaseOption get _caseOption => caseOptions[_case];

  int get _total =>
      basePrice +
      _caseOption.price +
      partSteps.fold(0, (sum, step) => sum + _part(step).price);

  void _addToCart() {
    final store = StoreScope.of(context);
    final product = Product(
      id: 'custom-${DateTime.now().microsecondsSinceEpoch}',
      name: AppStrings.customBuild,
      category: ProductCategory.gaming,
      image: _caseOption.image,
      price: _total,
      accent: _caseOption.color,
      specs: [
        for (final step in partSteps)
          Spec(step.icon, step.label, _part(step).name),
      ],
    );
    store
      ..addToCart(product)
      ..openTab(AppStore.cartTab);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= AppLayout.wideBreakpoint;
    final color = _caseOption.color;

    final preview = BuildPreview(
      option: _caseOption,
      height: wide ? 380 : 240,
      cpu: _part(cpuStep),
      gpu: _part(gpuStep),
      ram: _part(ramStep),
    );

    final steps = [
      StepTitle(
        Icons.desktop_windows_outlined,
        AppStrings.pickCase,
        first: wide,
      ),
      OptionGrid(
        count: caseOptions.length,
        builder: (i) => CaseCard(
          option: caseOptions[i],
          selected: i == _case,
          onTap: () => setState(() => _case = i),
        ),
      ),
      for (final (index, step) in partSteps.indexed) ...[
        StepTitle(step.icon, step.label),
        OptionGrid(
          count: step.parts.length,
          builder: (i) => PartCard(
            part: step.parts[i],
            color: color,
            selected: i == _selected[index],
            onTap: () => setState(() => _selected[index] = i),
          ),
        ),
      ],
      const SizedBox(height: AppSpacing.lg),
      const Text(AppStrings.baseIncluded, style: AppText.caption),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.builderTitle)),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.maxContentWidth,
          ),
          child: wide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: preview,
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: steps,
                        ),
                      ),
                    ),
                  ],
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [preview, ...steps],
                  ),
                ),
        ),
      ),
      bottomNavigationBar: Container(
        color: AppColors.surface,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PriceText(
                _total,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: color,
                ),
              ),
              const SizedBox(width: AppSpacing.xl),
              Flexible(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: ElevatedButton.icon(
                    onPressed: _addToCart,
                    style: ElevatedButton.styleFrom(backgroundColor: color),
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text(AppStrings.addToCart),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
