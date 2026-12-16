/// Represents a single product sold in the shop.
///
/// This model is used throughout the app: the Home screen grid, the
/// Product Details screen, and the Shopping Cart screen all read from
/// the same [Product] object so that information stays consistent.
class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final String description;
  final double rating;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.rating,
  });
}
