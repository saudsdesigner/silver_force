import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_colors.dart';

// قطع وأسعار تجريبية لصفحة "ركّب تجميعتك": بدّلها بقطعك الحقيقية.

class Part {
  const Part(
    this.name,
    this.price,
    this.score, {
    this.brand,
    this.socket,
    this.watts,
  });

  final String name;
  final int price;
  final String? brand;

  /// مقبس المعالج، ومنه تتحدد اللوحة الأم.
  final String? socket;

  /// قدرة مزود الطاقة المقترحة للكرت بالواط.
  final int? watts;

  /// قوة القطعة من 10، تغذي مؤشر الأداء التقريبي.
  final int score;
}

class PartStep {
  const PartStep(this.label, this.icon, this.parts, {this.initial = 0});

  final String label;
  final IconData icon;
  final List<Part> parts;
  final int initial;

  /// الشركات بترتيب ظهورها، وفاضية للقطع اللي ما تنقسم.
  List<String> get brands => {for (final part in parts) ?part.brand}.toList();

  Part named(String name) => parts.firstWhere((part) => part.name == name);
}

class CaseOption {
  const CaseOption(this.name, this.image, this.price, this.color);

  final String name;
  final String image;
  final int price;
  final Color color;
}

const basePrice = 1400;

const cpuStep = PartStep('المعالج', Icons.memory, [
  Part('Ryzen 5 7600', 599, 5, brand: 'AMD', socket: 'AM5'),
  Part('Ryzen 5 9600X', 699, 6, brand: 'AMD', socket: 'AM5'),
  Part('Ryzen 7 9700X', 1199, 7, brand: 'AMD', socket: 'AM5'),
  Part('Ryzen 7 9800X3D', 1899, 9, brand: 'AMD', socket: 'AM5'),
  Part('Ryzen 9 9900X', 1799, 9, brand: 'AMD', socket: 'AM5'),
  Part('Ryzen 9 9950X3D', 2999, 10, brand: 'AMD', socket: 'AM5'),
  Part('Core i5-14400F', 649, 5, brand: 'Intel', socket: 'LGA1700'),
  Part('Core i5-14600K', 949, 6, brand: 'Intel', socket: 'LGA1700'),
  Part('Core i7-14700K', 1499, 8, brand: 'Intel', socket: 'LGA1700'),
  Part('Core Ultra 5 245K', 1199, 7, brand: 'Intel', socket: 'LGA1851'),
  Part('Core Ultra 7 265K', 1699, 8, brand: 'Intel', socket: 'LGA1851'),
  Part('Core Ultra 9 285K', 2499, 10, brand: 'Intel', socket: 'LGA1851'),
], initial: 2);

const gpuStep = PartStep('كرت الشاشة', Icons.videogame_asset_outlined, [
  Part('RTX 5060', 1399, 5, brand: 'NVIDIA', watts: 550),
  Part('RTX 5060 Ti', 1899, 6, brand: 'NVIDIA', watts: 600),
  Part('RTX 5070', 2399, 7, brand: 'NVIDIA', watts: 650),
  Part('RTX 5070 Ti', 3499, 8, brand: 'NVIDIA', watts: 750),
  Part('RTX 5080', 4999, 9, brand: 'NVIDIA', watts: 850),
  Part('RTX 5090', 9999, 10, brand: 'NVIDIA', watts: 1000),
  Part('RX 7600', 1099, 4, brand: 'AMD', watts: 550),
  Part('RX 9060 XT', 1399, 5, brand: 'AMD', watts: 550),
  Part('RX 7800 XT', 2099, 6, brand: 'AMD', watts: 700),
  Part('RX 9070', 2599, 7, brand: 'AMD', watts: 650),
  Part('RX 9070 XT', 2999, 8, brand: 'AMD', watts: 750),
  Part('RX 7900 XTX', 4199, 9, brand: 'AMD', watts: 800),
], initial: 2);

const ramStep = PartStep('الرام', Icons.view_week_outlined, [
  Part('XPG 32GB', 449, 8, brand: 'XPG'),
  Part('XPG 64GB', 899, 9, brand: 'XPG'),
  Part('XPG 96GB', 1399, 10, brand: 'XPG'),
  Part('XPG 128GB', 1899, 10, brand: 'XPG'),
  Part('KingBank 32GB', 399, 8, brand: 'KingBank'),
  Part('KingBank 64GB', 799, 9, brand: 'KingBank'),
  Part('KingBank 96GB', 1249, 10, brand: 'KingBank'),
  Part('KingBank 128GB', 1699, 10, brand: 'KingBank'),
  Part('BIWIN 32GB', 419, 8, brand: 'BIWIN'),
  Part('BIWIN 64GB', 839, 9, brand: 'BIWIN'),
  Part('BIWIN 96GB', 1299, 10, brand: 'BIWIN'),
  Part('BIWIN 128GB', 1749, 10, brand: 'BIWIN'),
  Part('Corsair 32GB', 499, 8, brand: 'Corsair'),
  Part('Corsair 64GB', 999, 9, brand: 'Corsair'),
  Part('Corsair 96GB', 1549, 10, brand: 'Corsair'),
  Part('Corsair 128GB', 2099, 10, brand: 'Corsair'),
  Part('Kingston 32GB', 469, 8, brand: 'Kingston'),
  Part('Kingston 64GB', 949, 9, brand: 'Kingston'),
  Part('Kingston 96GB', 1449, 10, brand: 'Kingston'),
  Part('Kingston 128GB', 1999, 10, brand: 'Kingston'),
  Part('G.Skill 32GB', 489, 8, brand: 'G.Skill'),
  Part('G.Skill 64GB', 969, 9, brand: 'G.Skill'),
  Part('G.Skill 96GB', 1499, 10, brand: 'G.Skill'),
  Part('G.Skill 128GB', 2049, 10, brand: 'G.Skill'),
]);

const storageStep = PartStep('التخزين', Icons.storage, [
  Part('XPG 1TB', 299, 6, brand: 'XPG'),
  Part('XPG 2TB', 549, 8, brand: 'XPG'),
  Part('XPG 4TB', 1099, 10, brand: 'XPG'),
  Part('KingBank 1TB', 269, 6, brand: 'KingBank'),
  Part('KingBank 2TB', 499, 8, brand: 'KingBank'),
  Part('KingBank 4TB', 999, 10, brand: 'KingBank'),
  Part('BIWIN 1TB', 279, 6, brand: 'BIWIN'),
  Part('BIWIN 2TB', 519, 8, brand: 'BIWIN'),
  Part('BIWIN 4TB', 1049, 10, brand: 'BIWIN'),
  Part('Samsung 1TB', 399, 6, brand: 'Samsung'),
  Part('Samsung 2TB', 749, 8, brand: 'Samsung'),
  Part('Samsung 4TB', 1499, 10, brand: 'Samsung'),
  Part('WD 1TB', 369, 6, brand: 'WD'),
  Part('WD 2TB', 699, 8, brand: 'WD'),
  Part('WD 4TB', 1399, 10, brand: 'WD'),
  Part('Kingston 1TB', 329, 6, brand: 'Kingston'),
  Part('Kingston 2TB', 599, 8, brand: 'Kingston'),
  Part('Kingston 4TB', 1199, 10, brand: 'Kingston'),
]);

const partSteps = [cpuStep, gpuStep, ramStep, storageStep];

final caseOptions = [
  CaseOption('بنفسجي', AppAssets.product('pc_1'), 249, AppColors.violet),
  CaseOption('أزرق', AppAssets.product('pc_3'), 299, AppColors.cyan),
  CaseOption('أخضر', AppAssets.product('pc_2'), 249, AppColors.green),
  CaseOption('ناري', AppAssets.product('pc_4'), 349, AppColors.accent),
];
