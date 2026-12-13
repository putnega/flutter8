import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int qtyOf(String id) {
    final i = _items.indexWhere((e) => e.id == id);
    return i >= 0 ? _items[i].quantity : 0;
  }

  int get totalItems => _items.fold(0, (a, e) => a + e.quantity);

  double get totalAmount =>
      _items.fold(0.0, (sum, e) => sum + e.price * e.quantity);

  double get totalPrice => totalAmount;

  void addToCart(ProductModel product) {
    final i = _items.indexWhere((e) => e.id == product.id);
    if (i >= 0) {
      _items[i].quantity++;
    } else {
      _items.add(CartItem(
        id: product.id,
        title: product.name,
        price: product.price.toDouble(),
      ));
    }
    notifyListeners();
  }

  void incrementQuantity(String id) {
    final i = _items.indexWhere((e) => e.id == id);
    if (i >= 0) {
      _items[i].quantity++;
      notifyListeners();
    }
  }

  void decrementQuantity(String id) {
    final i = _items.indexWhere((e) => e.id == id);
    if (i >= 0) {
      if (_items[i].quantity > 1) {
        _items[i].quantity--;
      } else {
        _items.removeAt(i); // auto-remove saat 0
      }
      notifyListeners();
    }
  }
}