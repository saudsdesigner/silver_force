import 'package:material_ui/material_ui.dart';

enum ProductCategory {
  gaming('ألعاب'),
  design('تصميم'),
  streaming('بث'),
  accessories('ملحقات');

  const ProductCategory(this.label);

  final String label;
}

class Spec {
  const Spec(this.icon, this.label, this.value);

  final IconData icon;
  final String label;
  final String value;
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.image,
    required this.price,
    required this.accent,
    required this.specs,
  });

  final String id;
  final String name;
  final ProductCategory category;
  final String image;
  final int price;
  final Color accent;
  final List<Spec> specs;

  String get specsLine =>
      specs.take(2).map((spec) => '\u2068${spec.value}\u2069').join(' · ');
}
