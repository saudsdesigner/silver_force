import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/features/catalog/data/sample_products.dart';
import 'package:silver_force/features/catalog/models/product.dart';

class HeroSlide {
  const HeroSlide({
    required this.productId,
    required this.title,
    required this.word,
    required this.imageSize,
    required this.outline,
  });

  final String productId;
  final String title;

  final String word;
  final Size imageSize;

  /// حدود صندوق الجهاز بإحداثيات الصورة. لو بدّلت الصورة حدّثها.
  final List<Offset> outline;

  Product get product =>
      sampleProducts.firstWhere((product) => product.id == productId);
}

const heroSlides = [
  HeroSlide(
    productId: 'violet',
    title: AppStrings.heroTitle,
    word: 'VIOLET',
    imageSize: Size(800, 532),
    outline: [
      Offset(216, 178),
      Offset(394, 110),
      Offset(581, 143),
      Offset(590, 466),
      Offset(576, 478),
      Offset(532, 478),
      Offset(526, 468),
      Offset(420, 470),
      Offset(416, 482),
      Offset(368, 482),
      Offset(362, 470),
      Offset(266, 468),
      Offset(260, 480),
      Offset(228, 479),
      Offset(215, 465),
    ],
  ),
  HeroSlide(
    productId: 'ocean',
    title: AppStrings.heroTitleDesign,
    word: 'OCEAN',
    imageSize: Size(800, 1063),
    outline: [
      Offset(94, 384),
      Offset(537, 272),
      Offset(740, 347),
      Offset(768, 364),
      Offset(772, 972),
      Offset(548, 1010),
      Offset(72, 956),
    ],
  ),
  HeroSlide(
    productId: 'emerald',
    title: AppStrings.heroTitleGaming,
    word: 'EMERALD',
    imageSize: Size(800, 1200),
    outline: [
      Offset(178, 352),
      Offset(480, 181),
      Offset(704, 268),
      Offset(732, 890),
      Offset(500, 992),
      Offset(118, 838),
    ],
  ),
];
