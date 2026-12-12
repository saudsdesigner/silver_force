import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/features/builder/data/build_parts.dart';
import 'package:silver_force/features/builder/data/compatibility.dart';
import 'package:silver_force/features/catalog/models/product.dart';

// بيانات تجريبية: بدّلها بمنتجاتك وأسعارك وصورك الحقيقية.

Product _pc(
  String id,
  String name,
  ProductCategory category,
  String image,
  int price,
  Color accent, {
  required String cpu,
  required String gpu,
  required String ram,
  required String storage,
}) {
  return Product(
    id: id,
    name: name,
    category: category,
    image: image,
    price: price,
    accent: accent,
    specs: [
      Spec(Icons.memory, 'المعالج', cpu),
      Spec(Icons.videogame_asset_outlined, 'كرت الشاشة', gpu),
      Spec(Icons.view_week_outlined, 'الرام', ram),
      Spec(Icons.storage, 'التخزين', storage),
      ...matchingSpecs(cpuStep.named(cpu), gpuStep.named(gpu)),
    ],
  );
}

Product _accessory(
  String id,
  String name,
  int price,
  Color accent,
  List<Spec> specs,
) {
  return Product(
    id: id,
    name: name,
    category: ProductCategory.accessories,
    image: AppAssets.product(id),
    price: price,
    accent: accent,
    specs: specs,
  );
}

final sampleProducts = <Product>[
  _pc(
    'starter',
    'فورس ستارتر',
    ProductCategory.gaming,
    AppAssets.buildStarter,
    3900,
    AppColors.violet,
    cpu: 'Ryzen 5 9600X',
    gpu: 'RX 9060 XT',
    ram: 'KingBank 32GB',
    storage: 'KingBank 1TB',
  ),
  _pc(
    'pro',
    'فورس برو',
    ProductCategory.gaming,
    AppAssets.buildPro,
    7900,
    AppColors.cyan,
    cpu: 'Ryzen 7 9800X3D',
    gpu: 'RTX 5070',
    ram: 'XPG 32GB',
    storage: 'XPG 2TB',
  ),
  _pc(
    'max',
    'فورس ماكس',
    ProductCategory.design,
    AppAssets.buildMax,
    12900,
    AppColors.accent,
    cpu: 'Core Ultra 9 285K',
    gpu: 'RTX 5080',
    ram: 'Corsair 64GB',
    storage: 'Samsung 4TB',
  ),
  _pc(
    'stream',
    'فورس ستريم',
    ProductCategory.streaming,
    AppAssets.buildStream,
    8900,
    AppColors.red,
    cpu: 'Core Ultra 7 265K',
    gpu: 'RTX 5070',
    ram: 'BIWIN 32GB',
    storage: 'BIWIN 2TB',
  ),
  _pc(
    'prism',
    'فورس بريزم',
    ProductCategory.gaming,
    AppAssets.product('pc_7'),
    14500,
    AppColors.red,
    cpu: 'Ryzen 9 9950X3D',
    gpu: 'RTX 5090',
    ram: 'G.Skill 64GB',
    storage: 'Samsung 4TB',
  ),
  _pc(
    'ocean',
    'فورس أوشن',
    ProductCategory.gaming,
    AppAssets.product('pc_3'),
    9900,
    AppColors.cyan,
    cpu: 'Ryzen 7 9800X3D',
    gpu: 'RX 9070 XT',
    ram: 'XPG 32GB',
    storage: 'XPG 2TB',
  ),
  _pc(
    'violet',
    'فورس فايولت',
    ProductCategory.gaming,
    AppAssets.product('pc_1'),
    5400,
    AppColors.violet,
    cpu: 'Ryzen 5 9600X',
    gpu: 'RTX 5070',
    ram: 'KingBank 32GB',
    storage: 'KingBank 1TB',
  ),
  _pc(
    'emerald',
    'فورس إيمرلد',
    ProductCategory.gaming,
    AppAssets.product('pc_2'),
    6700,
    AppColors.green,
    cpu: 'Core Ultra 5 245K',
    gpu: 'RTX 5070',
    ram: 'XPG 32GB',
    storage: 'Kingston 1TB',
  ),
  _pc(
    'core',
    'فورس كور',
    ProductCategory.design,
    AppAssets.product('pc_4'),
    10500,
    AppColors.accent,
    cpu: 'Core Ultra 7 265K',
    gpu: 'RTX 5070',
    ram: 'Kingston 64GB',
    storage: 'WD 2TB',
  ),
  _pc(
    'frost',
    'فورس فروست',
    ProductCategory.design,
    AppAssets.product('pc_5'),
    6200,
    AppColors.cyan,
    cpu: 'Core Ultra 5 245K',
    gpu: 'RX 9060 XT',
    ram: 'BIWIN 32GB',
    storage: 'BIWIN 1TB',
  ),
  _pc(
    'snow',
    'فورس سنو',
    ProductCategory.streaming,
    AppAssets.product('pc_6'),
    11200,
    AppColors.violet,
    cpu: 'Ryzen 9 9900X',
    gpu: 'RTX 5080',
    ram: 'Corsair 32GB',
    storage: 'WD 2TB',
  ),
  _pc(
    'neon',
    'فورس نيون',
    ProductCategory.streaming,
    AppAssets.product('pc_8'),
    7400,
    AppColors.cyan,
    cpu: 'Ryzen 7 9700X',
    gpu: 'RX 9070',
    ram: 'XPG 32GB',
    storage: 'XPG 2TB',
  ),
  _accessory('monitor', 'شاشة منحنية 34 بوصة', 1899, AppColors.cyan, const [
    Spec(Icons.aspect_ratio, 'المقاس', '34 بوصة'),
    Spec(Icons.speed, 'التحديث', '144Hz'),
    Spec(Icons.panorama_horizontal, 'الشكل', 'منحنية'),
  ]),
  _accessory('keyboard', 'كيبورد ميكانيكي RGB', 349, AppColors.violet, const [
    Spec(Icons.keyboard, 'النوع', 'ميكانيكي'),
    Spec(Icons.lightbulb_outline, 'الإضاءة', 'RGB'),
    Spec(Icons.cable, 'الاتصال', 'سلكي'),
  ]),
  _accessory('mouse', 'ماوس ألعاب', 229, AppColors.accent, const [
    Spec(Icons.wifi, 'الاتصال', 'لاسلكي'),
    Spec(Icons.lightbulb_outline, 'الإضاءة', 'RGB'),
    Spec(Icons.tune, 'الحساسية', 'قابلة للتعديل'),
  ]),
  _accessory('headset', 'سماعة محيطية', 299, AppColors.red, const [
    Spec(Icons.surround_sound, 'الصوت', 'محيطي'),
    Spec(Icons.mic, 'المايك', 'مدمج'),
    Spec(Icons.cable, 'الاتصال', 'سلكي'),
  ]),
  _accessory('mic', 'مايك بث', 449, AppColors.green, const [
    Spec(Icons.usb, 'الاتصال', 'USB'),
    Spec(Icons.podcasts, 'الاستخدام', 'بث وتسجيل'),
    Spec(Icons.hearing, 'العزل', 'التقاط أمامي'),
  ]),
  _accessory('chair', 'كرسي ألعاب', 899, AppColors.accent, const [
    Spec(Icons.airline_seat_recline_extra, 'الظهر', 'قابل للإمالة'),
    Spec(Icons.chair_alt, 'المساند', 'للرقبة والظهر'),
    Spec(Icons.height, 'الارتفاع', 'قابل للتعديل'),
  ]),
];

final featuredProducts = sampleProducts.sublist(0, 6);

class Bundle {
  const Bundle(this.name, this.color, this._ids);

  final String name;
  final Color color;
  final List<String> _ids;

  /// أولها الجهاز، وبعده ملحقاته.
  List<Product> get products => [
    for (final id in _ids)
      sampleProducts.firstWhere((product) => product.id == id),
  ];
}

const sampleBundles = [
  Bundle('باقة البداية', AppColors.violet, ['starter', 'keyboard', 'mouse']),
  Bundle('باقة البث', AppColors.green, ['stream', 'mic', 'headset']),
  Bundle('باقة المحترف', AppColors.accent, ['max', 'monitor', 'chair']),
];
