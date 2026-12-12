import 'package:silver_force/features/catalog/models/product.dart';

class CartItem {
  const CartItem(this.product, this.quantity);

  final Product product;
  final int quantity;

  int get total => product.price * quantity;
}

class Order {
  const Order({
    required this.number,
    required this.items,
    required this.customerName,
    required this.phone,
    required this.city,
    required this.createdAt,
  });

  final String number;
  final List<CartItem> items;
  final String customerName;
  final String phone;
  final String city;
  final DateTime createdAt;

  int get total => items.fold(0, (sum, item) => sum + item.total);
}
