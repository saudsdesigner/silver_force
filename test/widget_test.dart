import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:silver_force/app.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/core/widgets/fly_to_cart.dart';
import 'package:silver_force/core/widgets/riyal_symbol.dart';
import 'package:silver_force/features/builder/views/builder_view.dart';
import 'package:silver_force/features/catalog/widgets/product_actions.dart';
import 'package:silver_force/features/catalog/widgets/product_card.dart';
import 'package:silver_force/features/home/widgets/category_tiles.dart';
import 'package:silver_force/features/home/widgets/hero/hero_showcase.dart';
import 'package:silver_force/features/home/widgets/setup_gallery.dart';
import 'package:silver_force/features/splash/splash_view.dart';

Future<void> openHome(WidgetTester tester) async {
  // شاشة طويلة عشان تنبني كل الأقسام، وبدون حركة المراوح المستمرة.
  tester.view.physicalSize = const Size(1200, 8000);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

  await tester.pumpWidget(const SilverForceApp());
  await tester.pump(SplashView.duration);
  await tester.pumpAndSettle();
}

Future<void> openLogin(WidgetTester tester) async {
  await openHome(tester);
  await tester.tap(find.widgetWithText(FilledButton, AppStrings.login));
  await tester.pumpAndSettle();
}

Future<void> signIn(WidgetTester tester) async {
  final fields = find.byType(TextFormField);
  await tester.enterText(fields.at(0), 'test@example.com');
  await tester.enterText(fields.at(1), 'test-password');
  await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.login));
  await tester.pumpAndSettle();
}

/// الخط الحقيقي، عشان قياسات النص تطابق اللي يشوفه المستخدم.
Future<void> loadFont() async {
  final loader = FontLoader('Tajawal');
  for (final weight in ['Regular', 'Medium', 'Bold', 'ExtraBold', 'Black']) {
    loader.addFont(rootBundle.load('assets/fonts/Tajawal-$weight.ttf'));
  }
  await loader.load();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadFont);

  testWidgets('login rejects empty fields', (tester) async {
    await openLogin(tester);

    await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.login));
    await tester.pump();

    expect(find.text(AppStrings.emailInvalid), findsOneWidget);
    expect(find.text(AppStrings.passwordRequired), findsOneWidget);
  });

  testWidgets('the store opens on home without signing in', (tester) async {
    await openHome(tester);

    expect(find.text(AppStrings.heroTitle), findsOneWidget);
    expect(find.byType(TextFormField), findsNothing);
  });

  testWidgets('a visitor can sign in and out', (tester) async {
    await openLogin(tester);
    await signIn(tester);

    expect(find.text(AppStrings.heroTitle), findsOneWidget);
    expect(find.widgetWithText(FilledButton, AppStrings.login), findsNothing);

    await tester.tap(find.widgetWithText(TextButton, AppStrings.account));
    await tester.pumpAndSettle();
    expect(find.text('test@example.com'), findsOneWidget);
    await tester.tap(find.widgetWithText(OutlinedButton, AppStrings.logout));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(FilledButton, AppStrings.login), findsOneWidget);
  });

  testWidgets('a visitor can create an account from the account tab', (
    tester,
  ) async {
    await openHome(tester);
    await tester.tap(find.widgetWithText(TextButton, AppStrings.account));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(OutlinedButton, AppStrings.signup));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Sara');
    await tester.enterText(fields.at(1), 'sara@example.com');
    await tester.enterText(fields.at(2), 'test-password');
    await tester.enterText(fields.at(3), 'test-password');
    await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.signup));
    await tester.pumpAndSettle();

    // يرجع لنفس المكان وهو مسجل.
    expect(find.text('sara@example.com'), findsOneWidget);
    expect(find.text(AppStrings.guestHint), findsNothing);
  });

  testWidgets('a visitor can leave the login screen', (tester) async {
    await openLogin(tester);

    await tester.tap(find.text(AppStrings.continueAsGuest));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.heroTitle), findsOneWidget);
  });

  testWidgets('the back button leaves login and sign up', (tester) async {
    await openLogin(tester);
    await tester.tap(find.byTooltip(AppStrings.back));
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsNothing);
    expect(find.text(AppStrings.heroTitle), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, AppStrings.login));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(AppStrings.noAccount));
    await tester.tap(find.text(AppStrings.noAccount));
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsNWidgets(4));

    await tester.tap(find.byTooltip(AppStrings.back));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.heroTitle), findsOneWidget);
  });

  testWidgets('hero switches the product and sells it', (tester) async {
    await openHome(tester);
    final hero = find.byType(HeroShowcase);
    Finder price(String amount) => find.descendant(
      of: hero,
      matching: find.textContaining(amount, findRichText: true),
    );
    expect(price('5,400'), findsOneWidget);

    await tester.tap(
      find.byWidgetPredicate(
        (widget) =>
            widget is Semantics &&
            widget.properties.label == 'فورس أوشن' &&
            widget.properties.selected != null,
      ),
    );
    await tester.pumpAndSettle();
    expect(price('9,900'), findsOneWidget);

    await tester.tap(
      find.descendant(of: hero, matching: find.byTooltip(AppStrings.addToCart)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, AppStrings.cart));
    await tester.pumpAndSettle();
    expect(find.text('فورس أوشن'), findsOneWidget);
  });

  testWidgets('category and search filter the builds', (tester) async {
    await openHome(tester);

    await tester.tap(find.widgetWithText(ChoiceChip, 'تصميم'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ProductCard, 'فورس ماكس'), findsOneWidget);
    expect(find.widgetWithText(ProductCard, 'فورس برو'), findsNothing);

    await tester.enterText(find.byType(TextField), 'غير موجود');
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.noResults), findsOneWidget);
  });

  testWidgets('tapping a build shows its details', (tester) async {
    await openHome(tester);

    await tester.tap(find.widgetWithText(ProductCard, 'فورس برو'));
    await tester.pumpAndSettle();

    // الواجهة تعرض مواصفات بعد، فنبحث داخل النافذة بس.
    final sheet = find.byType(BottomSheet);
    expect(
      find.descendant(of: sheet, matching: find.text('المعالج')),
      findsOneWidget,
    );
    expect(find.text(AppStrings.illustrativePhoto), findsOneWidget);
  });

  testWidgets('prices use the official Riyal symbol only', (tester) async {
    await openHome(tester);

    expect(find.byType(RiyalSymbol), findsWidgets);
    expect(find.textContaining('ر.س'), findsNothing);
  });

  testWidgets('tapping a gallery photo opens the viewer', (tester) async {
    await openHome(tester);

    final firstPhoto = find.descendant(
      of: find.byType(SetupGallery),
      matching: find.byType(InkWell),
    );
    await tester.tap(firstPhoto.first);
    await tester.pumpAndSettle();
    expect(find.text('1 / ${AppAssets.gallery.length}'), findsOneWidget);

    await tester.tap(find.byTooltip(AppStrings.close));
    await tester.pumpAndSettle();
    expect(find.byType(PageView), findsOneWidget);
  });

  testWidgets('favorites a product and lists it', (tester) async {
    await openHome(tester);

    final card = find.widgetWithText(ProductCard, 'فورس برو');
    await tester.tap(
      find.descendant(
        of: card,
        matching: find.byTooltip(AppStrings.addFavorite),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, AppStrings.favorites));
    await tester.pumpAndSettle();

    expect(find.byType(ProductCard), findsOneWidget);
  });

  testWidgets('places an order from the cart', (tester) async {
    await openHome(tester);

    final card = find.widgetWithText(ProductCard, 'فورس برو');
    final add = find.descendant(
      of: card,
      matching: find.byTooltip(AppStrings.addToCart),
    );
    await tester.tap(add);
    await tester.tap(add);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, AppStrings.cart));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsWidgets);

    await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.checkout));
    await tester.pumpAndSettle();
    final confirm = find.widgetWithText(
      ElevatedButton,
      AppStrings.confirmOrder,
    );

    await tester.tap(confirm);
    await tester.pump();
    expect(find.text(AppStrings.phoneInvalid), findsOneWidget);
    expect(find.text(AppStrings.cityRequired), findsOneWidget);

    final fields = find.byType(TextFormField);
    // الضيف يكتب اسمه في الطلب.
    await tester.enterText(fields.at(0), 'Sara');
    await tester.enterText(
      fields.at(1),
      '\u0660\u0665\u0660\u0660\u0660\u0660\u0660\u0660\u0660\u0660',
    );
    await tester.enterText(fields.at(2), 'الرياض');
    await tester.tap(confirm);
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.orderReceived), findsOneWidget);
    expect(find.text(AppStrings.newOrderToast), findsOneWidget);
    expect(find.textContaining('SF-1001'), findsWidgets);
    expect(find.textContaining('0500000000'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.myOrders));
    await tester.pumpAndSettle();
    expect(find.text('SF-1001'), findsOneWidget);
    expect(find.text(AppStrings.statusReceived), findsOneWidget);
  });

  testWidgets('tapping a category tile scrolls down to its products', (
    tester,
  ) async {
    await openHome(tester);
    tester.view.physicalSize = const Size(1280, 800);
    await tester.pumpAndSettle();

    final tile = find.descendant(
      of: find.byType(CategoryTiles),
      matching: find.text('ملحقات'),
    );
    await tester.ensureVisible(tile);
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getCenter(tile));
    await tester.pumpAndSettle();

    final title = find.text(AppStrings.productsTitle);
    expect(tester.getTopLeft(title).dy, inInclusiveRange(0, 250));
    expect(
      find.widgetWithText(ProductCard, 'كيبورد ميكانيكي RGB'),
      findsOneWidget,
    );
  });

  testWidgets('every screen fits a phone without overflow', (tester) async {
    await openHome(tester);
    final card = find.widgetWithText(ProductCard, 'فورس برو');
    for (final tooltip in [AppStrings.addToCart, AppStrings.addFavorite]) {
      await tester.tap(
        find.descendant(of: card, matching: find.byTooltip(tooltip)),
      );
    }

    tester.view.physicalSize = const Size(375, 812);
    await tester.pumpAndSettle();
    final home = find.byType(CustomScrollView).first;
    for (var i = 0; i < 30; i++) {
      await tester.drag(home, const Offset(0, -500));
      await tester.pumpAndSettle();
    }

    Future<void> openTab(IconData icon) async {
      await tester.tap(
        find.descendant(
          of: find.byType(BottomNavigationBar),
          matching: find.byIcon(icon),
        ),
      );
      await tester.pumpAndSettle();
    }

    await openTab(Icons.favorite_border);
    expect(find.byType(ProductCard), findsOneWidget);
    await openTab(Icons.shopping_cart_outlined);
    await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.checkout));
    await tester.pumpAndSettle();
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Sara');
    await tester.enterText(fields.at(1), '0500000000');
    await tester.enterText(fields.at(2), 'الرياض');
    final confirm = find.widgetWithText(
      ElevatedButton,
      AppStrings.confirmOrder,
    );
    await tester.ensureVisible(confirm);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.orderReceived), findsOneWidget);

    final orders = find.widgetWithText(ElevatedButton, AppStrings.myOrders);
    await tester.ensureVisible(orders);
    await tester.tap(orders);
    await tester.pumpAndSettle();
    expect(find.text('SF-1001'), findsOneWidget);

    // طلب كضيف، وبعده دعوة التسجيل وشاشتاها.
    await openTab(Icons.person_outline);
    await tester.tap(find.widgetWithText(ElevatedButton, AppStrings.login));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(AppStrings.noAccount));
    await tester.tap(find.text(AppStrings.noAccount));
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsNWidgets(4));
  });

  for (final size in const [Size(1280, 800), Size(375, 812)]) {
    testWidgets('builds a custom PC on a ${size.width.toInt()}px screen', (
      tester,
    ) async {
      await openHome(tester);
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();

      final start = find.text(AppStrings.builderStart);
      await tester.ensureVisible(start);
      await tester.pumpAndSettle();
      await tester.tap(start);
      await tester.pumpAndSettle();
      expect(find.byType(BuilderView), findsOneWidget);

      // الافتراضي 5,995 ريال، وترقية المعالج تزيده 700.
      Finder total(String amount) => find.descendant(
        of: find.byType(Scaffold).last,
        matching: find.textContaining(amount, findRichText: true),
      );
      expect(total('5,995'), findsWidgets);
      final bigger = find.text('Ryzen 7 9800X3D');
      await tester.ensureVisible(bigger);
      await tester.pumpAndSettle();
      await tester.tap(bigger);
      await tester.pumpAndSettle();
      expect(total('6,695'), findsWidgets);

      // معالج إنتل من جيل ثاني يغيّر مقبس اللوحة الأم.
      expect(find.text('AM5'), findsOneWidget);
      final intel = find.widgetWithText(ChoiceChip, 'Intel');
      await tester.ensureVisible(intel);
      await tester.pumpAndSettle();
      await tester.tap(intel);
      await tester.pumpAndSettle();
      final i7 = find.text('Core i7-14700K');
      await tester.ensureVisible(i7);
      await tester.pumpAndSettle();
      await tester.tap(i7);
      await tester.pumpAndSettle();
      expect(find.text('LGA1700'), findsOneWidget);

      await tester.tap(
        find.widgetWithText(ElevatedButton, AppStrings.addToCart),
      );
      await tester.pumpAndSettle();
      expect(find.byType(BuilderView), findsNothing);
      expect(find.text(AppStrings.customBuild), findsOneWidget);
    });
  }

  testWidgets('a product flies to the cart when added', (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const SilverForceApp());
    await tester.pump(SplashView.duration);
    // الواجهة فيها حركة مستمرة، فنقدّم الوقت يدوياً بدل pumpAndSettle.
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    await tester.tap(find.byType(QuickAddButton).first);
    await tester.pump();
    expect(find.byType(FlyingProduct), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.byType(FlyingProduct), findsNothing);
  });

  testWidgets('tapping the logo reloads the store and keeps the cart', (
    tester,
  ) async {
    await openHome(tester);
    await tester.tap(find.byType(QuickAddButton).first);
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip(AppStrings.refresh));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(SplashView), findsOneWidget);

    await tester.pump(SplashView.duration);
    await tester.pumpAndSettle();
    expect(find.byType(SplashView), findsNothing);
    expect(find.text(AppStrings.heroTitle), findsOneWidget);
    expect(find.widgetWithText(Badge, '1'), findsWidgets);
  });

  testWidgets('adds a whole bundle to the cart', (tester) async {
    await openHome(tester);

    await tester.tap(
      find.widgetWithText(ElevatedButton, AppStrings.addBundle).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, AppStrings.cart));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.delete_outline), findsNWidgets(3));
  });
}
