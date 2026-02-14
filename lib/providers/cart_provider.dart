import 'package:flutter/material.dart';
import '../models/product_model.dart';

class CartProvider with ChangeNotifier {
  // Map to store Product ID and the quantity
  final Map<String, int> _items = {};

  Map<String, int> get items => _items;

  int get totalItems => _items.values.fold(0, (sum, quantity) => sum + quantity);

  void addToCart(String productId) {
    if (_items.containsKey(productId)) {
      _items[productId] = _items[productId]! + 1;
    } else {
      _items[productId] = 1;
    }
    notifyListeners(); // This updates the UI automatically
  }

  void removeFromCart(String productId) {
    if (_items.containsKey(productId)) {
      if (_items[productId] == 1) {
        _items.remove(productId);
      } else {
        _items[productId] = _items[productId]! - 1;
      }
      notifyListeners();
    }
  }
}