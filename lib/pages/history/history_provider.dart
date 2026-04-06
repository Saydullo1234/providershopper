import 'package:flutter/material.dart';
import 'package:provider_shopper/models/product_model.dart';

class HistoryProvider extends ChangeNotifier {
  final List<Product> _likedProducts = [];

  List<Product> get likedProducts => List.unmodifiable(_likedProducts);

  void addProduct(Product product) {
    if (!_likedProducts.any((p) => p.id == product.id)) {
      _likedProducts.add(product);
      notifyListeners();
    }
  }

  void removeProduct(Product product) {
    _likedProducts.removeWhere((p) => p.id == product.id);
    notifyListeners();
  }

  void toggleLike(Product product) {
    final isLiked = _likedProducts.any((p) => p.id == product.id);
    if (isLiked) {
      removeProduct(product);
    } else {
      addProduct(product);
    }
  }

  void clearHistory() {
    _likedProducts.clear();
    notifyListeners();
  }
}