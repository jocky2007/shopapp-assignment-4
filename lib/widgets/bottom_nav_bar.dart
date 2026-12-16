import 'package:flutter/material.dart';

/// Task 5: Bottom navigation bar shared by `main.dart`.
///
/// This widget is intentionally "dumb": it just renders a
/// [BottomNavigationBar] from the [currentIndex] and [cartCount] it is
/// given, and reports taps back up through [onTap]. All of the actual
/// `setState()` logic that swaps the visible screen lives in the parent
/// (`main.dart`), which keeps this widget reusable and easy to test.
class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final int cartCount;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.cartCount,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedFontSize: 12,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.category),
          label: 'Products',
        ),
        BottomNavigationBarItem(
          icon: Badge(
            label: Text('$cartCount'),
            isLabelVisible: cartCount > 0,
            child: const Icon(Icons.shopping_cart),
          ),
          label: 'Cart',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}
