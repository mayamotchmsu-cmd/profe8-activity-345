import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';

const _kCartKey = 'cart_items_json';

class CartItem {
  final String id;
  final Product product;
  int quantity;

  CartItem({required this.id, required this.product, this.quantity = 1});
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  CartProvider() {
    _load();
  }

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
    _save();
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
    _save();
    notifyListeners();
  }

  void clear() {
    _items.clear();
    _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final list = _items.values.map((it) => {
          'product': {'id': it.product.id, 'name': it.product.name, 'price': it.product.price},
          'quantity': it.quantity,
        }).toList();
    await prefs.setString(_kCartKey, jsonEncode(list));
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey(_kCartKey)) return;
    final raw = prefs.getString(_kCartKey);
    if (raw == null) return;
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      _items.clear();
      for (final e in decoded) {
        final p = e['product'];
        final prod = Product(id: p['id'] as String, name: p['name'] as String, price: (p['price'] as num).toDouble());
        final qty = e['quantity'] as int;
        _items[prod.id] = CartItem(id: DateTime.now().toIso8601String(), product: prod, quantity: qty);
      }
      notifyListeners();
    } catch (_) {}
  }
}
