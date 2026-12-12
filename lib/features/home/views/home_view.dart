import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_layout.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/widgets/refresh_tap.dart';
import 'package:silver_force/core/widgets/reveal_on_scroll.dart';
import 'package:silver_force/features/auth/widgets/sign_in_button.dart';
import 'package:silver_force/features/catalog/data/sample_products.dart';
import 'package:silver_force/features/catalog/models/product.dart';
import 'package:silver_force/features/catalog/widgets/product_card.dart';
import 'package:silver_force/features/home/widgets/build_showcase.dart';
import 'package:silver_force/features/home/widgets/builder_banner.dart';
import 'package:silver_force/features/home/widgets/bundles_section.dart';
import 'package:silver_force/features/home/widgets/category_selector.dart';
import 'package:silver_force/features/home/widgets/category_tiles.dart';
import 'package:silver_force/features/home/widgets/hero/hero_showcase.dart';
import 'package:silver_force/features/home/widgets/lighting_studio.dart';
import 'package:silver_force/features/home/widgets/parallax_banner.dart';
import 'package:silver_force/features/home/widgets/search_field.dart';
import 'package:silver_force/features/home/widgets/section_title.dart';
import 'package:silver_force/features/home/widgets/setup_gallery.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _productsKey = GlobalKey();

  /// null = كل الأقسام.
  ProductCategory? _category;
  String _query = '';

  List<Product> get _visibleProducts => [
    for (final product in sampleProducts)
      if ((_category == null || product.category == _category) &&
          product.name.contains(_query.trim()))
        product,
  ];

  void _scrollToProducts() {
    Scrollable.ensureVisible(
      _productsKey.currentContext!,
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOutCubic,
    );
  }

  void _showCategory(ProductCategory category) {
    setState(() => _category = category);
    _scrollToProducts();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final wide = screenWidth >= AppLayout.wideBreakpoint;
    final side = AppLayout.side(screenWidth);
    final gap = AppSpacing.section(screenWidth);

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HeroShowcase(
                wide: wide,
                sidePadding: side,
                onBrowse: _scrollToProducts,
                header: wide ? null : const _MobileHeader(),
              ),
              BuildShowcase(
                // يعيد تهيئة العرض لما يتغير المقاس بين جوال وعريض.
                key: ValueKey(wide),
                products: featuredProducts,
                wide: wide,
                sidePadding: side,
              ),
              _Section(
                side: side,
                title: AppStrings.categoriesTitle,
                subtitle: AppStrings.categoriesSubtitle,
                child: CategoryTiles(wide: wide, onSelected: _showCategory),
              ),
              _Section(
                side: side,
                title: AppStrings.bundlesTitle,
                subtitle: AppStrings.bundlesSubtitle,
                child: BundlesSection(wide: wide),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(side, gap, side, 0),
                child: RevealOnScroll(child: BuilderBanner(wide: wide)),
              ),
              _Section(
                side: side,
                title: AppStrings.galleryTitle,
                subtitle: AppStrings.gallerySubtitle,
                child: SetupGallery(wide: wide),
              ),
              SizedBox(height: gap),
              ParallaxBanner(wide: wide),
              _Section(
                side: side,
                title: AppStrings.lightingTitle,
                subtitle: AppStrings.lightingSubtitle,
                child: const LightingStudio(),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: side),
                child: _buildFilters(),
              ),
            ],
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(side, AppSpacing.lg, side, gap),
          sliver: _buildGrid(),
        ),
      ],
    );
  }

  Widget _buildFilters() {
    final category = _category;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          key: _productsKey,
          title: AppStrings.productsTitle,
          subtitle: AppStrings.productsSubtitle,
        ),
        SearchField(onChanged: (value) => setState(() => _query = value)),
        const SizedBox(height: AppSpacing.md),
        CategorySelector(
          categories: [
            AppStrings.allCategories,
            for (final category in ProductCategory.values) category.label,
          ],
          selectedIndex: category == null ? 0 : category.index + 1,
          onSelected: (index) => setState(
            () => _category = index == 0
                ? null
                : ProductCategory.values[index - 1],
          ),
        ),
      ],
    );
  }

  Widget _buildGrid() {
    final products = _visibleProducts;
    if (products.isEmpty) {
      return const SliverToBoxAdapter(
        child: Center(child: Text(AppStrings.noResults)),
      );
    }

    return SliverGrid.builder(
      gridDelegate: productGridDelegate,
      itemCount: products.length,
      itemBuilder: (context, index) => ProductCard(
        key: ValueKey(products[index].id),
        product: products[index],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.side,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final double side;
  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: side),
      child: RevealOnScroll(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionTitle(title: title, subtitle: subtitle),
            child,
          ],
        ),
      ),
    );
  }
}

class _MobileHeader extends StatelessWidget {
  const _MobileHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        RefreshTap(child: Image.asset(AppAssets.logo, width: 40, height: 40)),
        const SizedBox(width: 10),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.appName,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              AppStrings.greeting,
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ],
        ),
        const Spacer(),
        const SignInButton(),
      ],
    );
  }
}
