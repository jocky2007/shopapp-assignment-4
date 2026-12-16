import 'package:flutter/material.dart';

import 'models/cart.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_details.dart';
import 'screens/profile_screen.dart';
import 'widgets/bottom_nav_bar.dart';

void main() {
  runApp(const ShoppingApp());
}

/// Root widget of the Online Shopping Application.
class ShoppingApp extends StatelessWidget {
  const ShoppingApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF2F6FED);

    return MaterialApp(
      title: 'ShopEase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.black87,
          elevation: 0,
          centerTitle: false,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: const RootNavigation(),
    );
  }
}

/// Task 5: Navigation and Functionality.
///
/// This single [StatefulWidget] owns the [Cart] instance and the
/// `currentIndex` for the [BottomNavigationBar]. Keeping both pieces of
/// state here — instead of inside each tab — is what lets the Cart
/// badge and the Cart screen itself stay in sync no matter which screen
/// the user added a product from.
class RootNavigation extends StatefulWidget {
  const RootNavigation({super.key});

  @override
  State<RootNavigation> createState() => _RootNavigationState();
}

class _RootNavigationState extends State<RootNavigation> {
  int _currentIndex = 0;
  final Cart _cart = Cart();

  void _onTabTapped(int index) {
    setState(() => _currentIndex = index);
  }

  /// Opens the Product Details screen for [product] on top of whichever
  /// tab is currently showing (Home or Products/Categories can both
  /// trigger this).
  void _openProductDetails(Product product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ProductDetailsScreen(
          product: product,
          cart: _cart,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(cart: _cart, onProductTap: _openProductDetails),
      CategoriesScreen(cart: _cart, onProductTap: _openProductDetails),
      CartScreen(cart: _cart),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: ListenableBuilder(
        listenable: _cart,
        builder: (context, _) => AppBottomNavBar(
          currentIndex: _currentIndex,
          onTap: _onTabTapped,
          cartCount: _cart.itemCount,
        ),
      ),
    );
  }
}
