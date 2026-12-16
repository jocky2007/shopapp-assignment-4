import 'package:flutter/foundation.dart';

import 'cart_item.dart';
import 'product.dart';

/// Holds the shopping cart state for the whole app.
///
/// [Cart] extends [ChangeNotifier] so that any widget listening to it
/// (via [AnimatedBuilder] / [ListenableBuilder]) rebuilds automatically
/// whenever an item is added, removed, or its quantity changes. A single
/// instance of this class is created once in `main.dart` and passed down
/// to every screen, which is how "Add to Cart" on the Home screen and the
/// Product Details screen is reflected instantly on the Cart screen.
class Cart extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  /// Read-only view of the cart contents, keyed by product id.
  Map<String, CartItem> get items => Map.unmodifiable(_items);

  /// Total number of individual units in the cart (used for the badge on
  /// the Shopping Cart bottom navigation icon).
  int get itemCount =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  /// Grand total price of everything currently in the cart.
  double get totalAmount =>
      _items.values.fold(0.0, (sum, item) => sum + item.totalPrice);

  bool contains(String productId) => _items.containsKey(productId);

  /// Adds [product] to the cart. If it is already present, its quantity
  /// is increased by [quantity] instead of creating a duplicate entry.
  void addToCart(Product product, {int quantity = 1}) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity += quantity;
    } else {
      _items[product.id] = CartItem(product: product, quantity: quantity);
    }
    notifyListeners();
  }

  void incrementQuantity(String productId) {
    if (_items.containsKey(productId)) {
      _items[productId]!.quantity++;
      notifyListeners();
    }
  }

  /// Decrements the quantity of a line item. If the quantity reaches
  /// zero, the item is removed entirely from the cart.
  void decrementQuantity(String productId) {
    if (_items.containsKey(productId)) {
      if (_items[productId]!.quantity > 1) {
        _items[productId]!.quantity--;
      } else {
        _items.remove(productId);
      }
      notifyListeners();
    }
  }

  void removeFromCart(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
