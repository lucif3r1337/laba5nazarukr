import 'package:flutter/foundation.dart';

import '../models/product.dart';
import '../models/user.dart';

class AppState extends ChangeNotifier {
  Set<String> _favorites = {};
  Map<Product, int> _cart = {};
  User _currentUser = const User(
    name: 'Роман Назарук',
    email: 'roman@example.com',
  );

  User get currentUser => _currentUser;
  Map<Product, int> get cart => Map.unmodifiable(_cart);
  int get cartItemsCount => _cart.values.fold(0, (sum, value) => sum + value);
  int get cartTotal => _cart.entries.fold(
    0,
    (sum, entry) => sum + entry.key.price * entry.value,
  );
  bool isFavorite(Product product) => _favorites.contains(product.id);

  void toggleFavorite(Product product) {
    _favorites = isFavorite(product)
        ? ({..._favorites}..remove(product.id))
        : {..._favorites, product.id};
    notifyListeners();
  }

  void addToCart(Product product) {
    _cart = {..._cart, product: (_cart[product] ?? 0) + 1};
    notifyListeners();
  }

  void removeFromCart(Product product) {
    final quantity = _cart[product] ?? 0;
    if (quantity == 0) return;
    _cart = quantity == 1
        ? ({..._cart}..remove(product))
        : {..._cart, product: quantity - 1};
    notifyListeners();
  }

  String? saveUser(String name, String email) {
    final cleanName = name.trim();
    final cleanEmail = email.trim();
    if (cleanName.isEmpty) return 'Вкажіть ім’я.';
    if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(cleanEmail)) {
      return 'Перевірте адресу email.';
    }
    _currentUser = User(name: cleanName, email: cleanEmail);
    notifyListeners();
    return null;
  }
}
