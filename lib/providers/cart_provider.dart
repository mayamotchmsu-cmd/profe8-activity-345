import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartItem {
  final String id;
  final Product product;
  int quantity;

  CartItem({required this.id, required this.product, this.quantity = 1});
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => Map.unmodifiable(_items);

  int get itemCount => _items.values.fold(0, (sum, it) => sum + it.quantity);

  double get totalPrice => _items.values.fold(
    0.0,
    (sum, it) => sum + it.product.price * it.quantity,
  );

  void addProduct(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity += 1;
    } else {
      _items[product.id] = CartItem(
        id: DateTime.now().toIso8601String(),
        product: product,
      );
    }
    notifyListeners();
  }

  void removeSingle(Product product) {
    if (!_items.containsKey(product.id)) return;
    final item = _items[product.id]!;
    if (item.quantity > 1) {
      item.quantity -= 1;
    } else {
      _items.remove(product.id);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
