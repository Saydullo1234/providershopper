import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../history/history_provider.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final likedProducts = context.watch<HistoryProvider>().likedProducts;

    return Scaffold(
      appBar: AppBar(title: const Text("Liked Products")),
      body: likedProducts.isEmpty
          ? const Center(child: Text("No liked products yet"))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: likedProducts.length,
        itemBuilder: (context, index) {
          final product = likedProducts[index];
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
        },
      ),
    );
  }
}