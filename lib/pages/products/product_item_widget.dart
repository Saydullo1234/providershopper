import 'package:flutter/material.dart';
import 'package:provider_shopper/models/product_model.dart';

class ProductItemWidget extends StatelessWidget {
  final Product product;

  const ProductItemWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: product.images.isNotEmpty
            ? Image.network(product.images[0], width: 50, fit: BoxFit.cover)
            : const Icon(Icons.image_not_supported),
        title: Text(product.title),
        subtitle: Text("${product.price} sum"),
        trailing: const Icon(Icons.favorite, color: Colors.red),
      ),
    );
  }
}