import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_assets.dart';
import 'package:silver_force/core/constants/app_colors.dart';

// قطع وأسعار تجريبية لصفحة "ركّب تجميعتك": بدّلها بقطعك الحقيقية.

class Part {
  const Part(this.name, this.price, this.score);

  final String name;
  final int price;

  /// قوة القطعة من 10، تغذي مؤشر الأداء التقريبي.
  final int score;
}

class PartStep {
  const PartStep(this.label, this.icon, this.parts, {this.initial = 0});

  final String label;
  final IconData icon;
  final List<Part> parts;
  final int initial;
}

class CaseOption {
  const CaseOption(this.name, this.image, this.price, this.color);

  final String name;
  final String image;
  final int price;
  final Color color;
}

const basePrice = 1400;

// العمودين في الصفحة: AMD و Intel للمعالجات، و NVIDIA و AMD للكروت.
const cpuStep = PartStep('المعالج', Icons.memory, [
  Part('Ryzen 5 9600X', 699, 5),
  Part('Core Ultra 5 245K', 1199, 7),
  Part('Ryzen 7 9800X3D', 1899, 9),
  Part('Core Ultra 7 265K', 1699, 8),
  Part('Ryzen 9 9950X', 2599, 10),
  Part('Core Ultra 9 285K', 2499, 10),
], initial: 1);

const gpuStep = PartStep('كرت الشاشة', Icons.videogame_asset_outlined, [
  Part('RTX 5070', 2399, 7),
  Part('RX 9060 XT', 1399, 5),
  Part('RTX 5080', 4999, 9),
  Part('RX 9070', 2599, 7),
  Part('RTX 5090', 9999, 10),
  Part('RX 9070 XT', 2999, 8),
]);

const ramStep = PartStep('الرام', Icons.view_week_outlined, [
  Part('رام 16GB', 249, 5),
  Part('رام 32GB', 449, 8),
  Part('رام 64GB', 899, 10),
], initial: 1);

const storageStep = PartStep('التخزين', Icons.storage, [
  Part('1TB SSD', 299, 6),
  Part('2TB SSD', 549, 8),
  Part('4TB SSD', 1099, 10),
]);

const partSteps = [cpuStep, gpuStep, ramStep, storageStep];

final caseOptions = [
  CaseOption('بنفسجي', AppAssets.product('pc_1'), 249, AppColors.violet),
  CaseOption('أزرق', AppAssets.product('pc_3'), 299, AppColors.cyan),
  CaseOption('أخضر', AppAssets.product('pc_2'), 249, AppColors.green),
  CaseOption('ناري', AppAssets.product('pc_4'), 349, AppColors.accent),
];
