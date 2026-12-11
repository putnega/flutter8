import 'package:flutter/material.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, int> _items = {};
  final Map<String, ProductModel> _products = {}; // id produk -> jumlah

  int qtyOf(String id) => _items[id] ?? 0;

  int get totalItems => _items.values.fold(0, (a, b) => a + b);

    double get totalPrice => _items.entries.fold(
      0.0,
      (sum, e) => sum + _products[e.key]!.price * e.value,
    );

  void addToCart(ProductModel product) {
    _products[product.id] = product;
    _items[product.id] = qtyOf(product.id) + 1;
    notifyListeners();
  }

  void removeFromCart(ProductModel product) {
    final next = qtyOf(product.id) - 1;
    if (next <= 0) {
      _items.remove(product.id);
      _products.remove(product.id);
    } else {
      _items[product.id] = next;
    }
    notifyListeners();
  }
}