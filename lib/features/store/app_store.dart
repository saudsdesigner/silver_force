import 'package:flutter/foundation.dart';
import 'package:silver_force/features/catalog/models/product.dart';
import 'package:silver_force/features/store/order.dart';

/// محفوظة في الذاكرة فقط، وتنمسح مع إغلاق التطبيق. لما يصير فيه سيرفر
/// هنا مكان الربط.
class AppStore extends ChangeNotifier {
  static const homeTab = 0;
  static const cartTab = 1;
  static const favoritesTab = 2;
  static const accountTab = 3;

  int _tab = homeTab;
  String? _name;
  String? _email;
  final Map<Product, int> _cart = {};
  final Set<Product> _favorites = {};
  final List<Order> _orders = [];

  int get tab => _tab;
  String? get name => _name;
  String? get email => _email;
  bool get isSignedIn => _email != null;

  List<CartItem> get cartItems => [
    for (final entry in _cart.entries) CartItem(entry.key, entry.value),
  ];
  int get cartCount => _cart.values.fold(0, (sum, q) => sum + q);
  int get cartTotal => cartItems.fold(0, (sum, item) => sum + item.total);
  int quantityOf(Product product) => _cart[product] ?? 0;

  List<Product> get favorites => _favorites.toList();
  bool isFavorite(Product product) => _favorites.contains(product);

  List<Order> get orders => _orders.reversed.toList();

  void openTab(int tab) {
    _tab = tab;
    notifyListeners();
  }

  void signIn({required String email, String? name}) {
    _email = email.trim();
    _name = name?.trim() ?? _email!.split('@').first;
    notifyListeners();
  }

  void signOut() {
    _name = null;
    _email = null;
    _tab = homeTab;
    _cart.clear();
    _favorites.clear();
    _orders.clear();
    notifyListeners();
  }

  void setQuantity(Product product, int quantity) {
    if (quantity <= 0) {
      _cart.remove(product);
    } else {
      _cart[product] = quantity;
    }
    notifyListeners();
  }

  void addToCart(Product product) =>
      setQuantity(product, quantityOf(product) + 1);

  void toggleFavorite(Product product) {
    if (!_favorites.remove(product)) _favorites.add(product);
    notifyListeners();
  }

  Order placeOrder({
    required String customerName,
    required String phone,
    required String city,
  }) {
    final order = Order(
      number: 'SF-${1001 + _orders.length}',
      items: cartItems,
      customerName: customerName.trim(),
      phone: phone,
      city: city.trim(),
      createdAt: DateTime.now(),
    );
    _orders.add(order);
    _cart.clear();
    notifyListeners();
    return order;
  }
}
