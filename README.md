# ShopEase — Online Shopping Application (Flutter)

A Mobile Computing assignment project: a shopping app with a product
grid, product details, a shopping cart, and a profile screen, tied
together with a bottom navigation bar.

## Running the project

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel).
2. From this folder, fetch dependencies:
   ```
   flutter pub get
   ```
3. Run on an emulator or a connected Android device:
   ```
   flutter run
   ```

The app needs an internet connection the first time each screen loads,
since product and profile images are loaded from `picsum.photos` (a
free placeholder image service) rather than bundled as assets.

## Project structure

```
lib/
├── main.dart                 # App entry point, theme, RootNavigation (bottom nav + routing)
├── models/
│   ├── product.dart          # Product data class
│   ├── cart_item.dart        # One line item (product + quantity) in the cart
│   └── cart.dart             # Cart state (ChangeNotifier) shared across all screens
├── data/
│   └── products.dart         # 10 sample products + category list
├── screens/
│   ├── home_screen.dart      # Task 1: logo, search bar, categories, product GridView
│   ├── product_details.dart  # Task 2: large image, description, rating, quantity, Add to Cart
│   ├── cart_screen.dart      # Task 3: cart list, qty +/-, remove, total, checkout
│   ├── categories_screen.dart# Products/Categories tab (browse by category)
│   └── profile_screen.dart   # Task 4: avatar, name/email, edit, menu items
└── widgets/
    ├── product_card.dart     # Reusable grid tile (image, name, price, add-to-cart)
    └── bottom_nav_bar.dart   # Task 5: BottomNavigationBar with cart-count badge
```

## How state flows (Task 5)

- A single `Cart` instance is created once in `RootNavigation`
  (`main.dart`) and passed down to `HomeScreen`, `CategoriesScreen`,
  `ProductDetailsScreen`, and `CartScreen`.
- `Cart` extends `ChangeNotifier`. Any screen that adds, removes, or
  changes the quantity of an item calls a method on it, which calls
  `notifyListeners()`.
- `CartScreen` and the bottom nav bar's cart badge are both wrapped in
  a `ListenableBuilder` listening to that same `Cart`, so they update
  immediately — no matter which screen the product was added from.
- `RootNavigation` keeps the selected tab in `_currentIndex` and swaps
  the visible screen with an `IndexedStack`, updated via `setState()`
  inside `_onTabTapped`, exactly as the assignment's Task 5 describes.
- Opening a product's details pushes `ProductDetailsScreen` with
  `Navigator.push`, independent of the bottom nav, so the back arrow
  returns to whichever tab was open (Home or Products).

See `Widget_Explanation.md` for a per-widget description of why each
Flutter widget was chosen, for the "brief explanation of widgets used"
submission requirement.
