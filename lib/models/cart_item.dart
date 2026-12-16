import 'product.dart';

/// A single line item inside the shopping cart: a [Product] plus the
/// quantity of that product the user wants to buy.
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  /// Price of this line item (unit price * quantity).
  double get totalPrice => product.price * quantity;
}
