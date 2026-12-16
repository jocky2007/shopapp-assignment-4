# Flutter Widgets Used — Explanation

## Task 1: Home Screen
- **CustomScrollView / Sliver widgets** — lets the app bar area, search bar,
  category chips, and the product grid all scroll together as one screen
  instead of nesting scrollables inside each other.
- **TextField** — the search bar; its `onChanged` calls `setState()` to
  filter the product list as the user types.
- **ChoiceChip (in a horizontal ListView)** — the category selector
  (Electronics, Clothing, Shoes, Accessories); tapping one calls
  `setState()` to change which products are shown.
- **GridView (via SliverGrid + SliverGridDelegateWithFixedCrossAxisCount)**
  — lays the products out in a responsive two-column grid.
- **Card / InkWell / Image.network / Row / Column** (inside `ProductCard`)
  — each product tile: `Card` gives elevation and rounded corners,
  `InkWell` makes the whole tile tappable with a ripple, `Image.network`
  shows the product photo, and `Row`/`Column` lay out the name, price,
  and the add-to-cart icon button.

## Task 2: Product Details Screen
- **SingleChildScrollView + Column** — lets a long details page (image,
  text, quantity selector) scroll on smaller screens without overflow.
- **AspectRatio + Image.network** — displays a large, consistently
  square product image.
- **Row of Icon(Icons.star) widgets** — a simple 5-star rating display
  built from the product's numeric rating.
- **IconButton (+/-) and Text** — the quantity selector; each button
  calls `setState()` to increment/decrement a local `_quantity` field.
- **ElevatedButton.icon** — the "Add to Cart" action, placed in
  `bottomNavigationBar` so it stays pinned at the bottom of the screen.
- **IconButton in the AppBar `leading`** — explicit back navigation,
  in addition to the default back arrow.

## Task 3: Shopping Cart Screen
- **ListenableBuilder** — rebuilds the cart UI automatically whenever
  the shared `Cart` (a `ChangeNotifier`) changes, from any screen.
- **ListView.builder** — efficiently renders one row per cart item,
  only building what's on screen.
- **Row / Column / ClipRRect / Image.network** — each cart row's
  layout: thumbnail image, name, price, and quantity controls.
- **IconButton (+/-)** — calls `cart.incrementQuantity()` /
  `cart.decrementQuantity()`, which both call `notifyListeners()`.
- **IconButton (delete)** — calls `cart.removeFromCart()` to remove a
  line item entirely.
- **ElevatedButton ("Checkout")** — shows a confirmation `AlertDialog`
  and then clears the cart.

## Task 4: Profile Screen
- **CircleAvatar** — the circular profile picture.
- **Column / Row** — arranges the avatar beside the name, email, and
  "Edit Profile" button.
- **OutlinedButton.icon** — the Edit Profile action.
- **ListTile (in `_ProfileMenuItem`)** — each menu row (My Orders,
  Address, Payment Methods, Settings, Logout), with a leading icon,
  label, and trailing chevron.
- **Divider** — visually separates the profile header, the menu, and
  the Logout action.

## Task 5: Navigation
- **BottomNavigationBar / BottomNavigationBarItem** — the four tabs
  (Home, Products, Cart, Profile), built with `Icons.home`,
  `Icons.category`, `Icons.shopping_cart`, and `Icons.person`.
- **Badge** — layered on the cart icon to show the live item count.
- **IndexedStack** — keeps all four tabs' state alive (e.g. the
  Home screen's search text, or scroll position) while only showing
  the selected one, switched via `setState()` in `_onTabTapped`.
- **Navigator.push / MaterialPageRoute** — pushes the Product Details
  screen on top of the current tab when a product is tapped, separate
  from the bottom nav's tab switching.

## Shared / supporting widgets
- **ChangeNotifier (`Cart` model)** — not a visual widget, but the
  mechanism that lets Add to Cart on Home/Categories/Details update the
  Cart screen and the nav bar badge without manually passing data
  between every screen.
- **MaterialApp + ThemeData** (`main.dart`) — defines the app-wide
  color scheme, typography, and button styling referenced by every
  screen above.
