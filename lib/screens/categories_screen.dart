import 'package:flutter/material.dart';

import '../data/products.dart';
import '../models/cart.dart';
import '../models/product.dart';

/// Products / Categories tab.
///
/// Lists each category as an expandable section with the matching
/// products, so the user can browse the whole catalog grouped by
/// category instead of filtering the Home screen grid.
class CategoriesScreen extends StatelessWidget {
  final Cart cart;
  final ValueChanged<Product> onProductTap;

  const CategoriesScreen({
    super.key,
    required this.cart,
    required this.onProductTap,
  });

  @override
  Widget build(BuildContext context) {
    final realCategories = categories.where((c) => c != 'All').toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: realCategories.length,
        itemBuilder: (context, index) {
          final category = realCategories[index];
          final products =
              sampleProducts.where((p) => p.category == category).toList();

          return ExpansionTile(
            initiallyExpanded: index == 0,
            leading: Icon(_iconFor(category)),
            title: Text(
              category,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            children: products
                .map(
                  (product) => ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        product.imageUrl,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.image_not_supported),
                      ),
                    ),
                    title: Text(product.name),
                    subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.add_shopping_cart),
                      onPressed: () {
                        cart.addToCart(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${product.name} added to cart')),
                        );
                      },
                    ),
                    onTap: () => onProductTap(product),
                  ),
                )
                .toList(),
          );
        },
      ),
    );
  }

  IconData _iconFor(String category) {
    switch (category) {
      case 'Electronics':
        return Icons.devices_other;
      case 'Clothing':
        return Icons.checkroom;
      case 'Shoes':
        return Icons.directions_walk;
      case 'Accessories':
        return Icons.watch;
      default:
        return Icons.category;
    }
  }
}
