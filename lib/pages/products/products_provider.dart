import 'dart:core';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shopper/models/category_model.dart';
import 'package:provider_shopper/models/product_model.dart';
import 'package:provider_shopper/service/mock_data.dart';

import '../history/history_provider.dart';

class ProductsProvider extends ChangeNotifier {
  List<Product> _products =[];
  final String categoryId;
  late Category category;



  ProductsProvider({required this.category, required this.categoryId, required List<Product>products}) {
     _products == products;
     categoryId;
     category;
  }

  void toggleLike(String productId, BuildContext context) {
    final index = _products.indexWhere((p) => p.id == productId);
    if (index != -1) {
      _products[index].isLiked = !_products[index].isLiked;

      final product = _products[index];
      final historyProvider = Provider.of<HistoryProvider>(context, listen: false);

      if (_products[index].isLiked) {
        historyProvider.addProduct(product);
      } else {
        historyProvider.removeProduct(product);
      }

      notifyListeners();
    }
  }

  List<Product> get likedProducts =>
      _products.where((p) => p.isLiked).toList();

  // Avval loading yoki dummy data funksiyasi bo‘lsa shunday:
  void loadProducts() {
    _products = [
      Product(id: '1', name: "Ice cream Imkon", price: 2000, image: "icecream.png", title: '', categoryId: '', images: [], createdDate: '', size: ''),
      Product(id: '2', name: "Nestle Loctel Nestle", price: 2000, image: "nestle.png", title: '', categoryId: '', images: [], createdDate: '', size: ''),
      Product(id: '3', name: "Pure Butter Dromona", price: 2000, image: "butter.png", title: '', categoryId: '', images: [], createdDate: '', size: ''),
      // boshqa productlar...
    ];
    notifyListeners();
  }
}


  void getCategory() {
  }

  void getProducts() {
    final products = productsMock
        .map((product) => Product.fromJson(product)).toList();
    products.copyWith(products: products);
  }

extension on List<Product> {
  copyWith({required List<Product> products}) {}
}
