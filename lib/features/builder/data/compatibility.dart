import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_strings.dart';
import 'package:silver_force/features/builder/data/build_parts.dart';
import 'package:silver_force/features/catalog/models/product.dart';

/// اللوحة الأم ومزود الطاقة المناسبين للمعالج والكرت.
List<Spec> matchingSpecs(Part cpu, Part gpu) => [
  Spec(Icons.developer_board, AppStrings.motherboard, cpu.socket!),
  Spec(Icons.power, AppStrings.powerSupply, '${gpu.watts}W'),
];
