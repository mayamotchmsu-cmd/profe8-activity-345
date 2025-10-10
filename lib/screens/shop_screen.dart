import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  static final List<Product> sampleProducts = [
    Product(id: 'p1', name: 'Banana', price: 0.5),
    Product(id: 'p2', name: 'Apple', price: 0.75),
    Product(id: 'p3', name: 'Orange', price: 0.65),
    Product(id: 'p4', name: 'Mango', price: 1.25),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Shop'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () =>
                Provider.of<ThemeProvider>(context, listen: false).toggle(),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/cart'),
              child: Row(
                children: [
                  const Icon(Icons.shopping_cart),
                  const SizedBox(width: 6),
                  Text(cart.itemCount.toString()),
                ],
              ),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: sampleProducts.length,
        itemBuilder: (ctx, i) {
          final p = sampleProducts[i];
          return ListTile(
            title: Text(p.name),
            subtitle: Text('\u20b1${p.price.toStringAsFixed(2)}'),
            trailing: ElevatedButton(
              onPressed: () => cart.addProduct(p),
              child: const Text('Add'),
            ),
          );
        },
      ),
    );
  }
}
