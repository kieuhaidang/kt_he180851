import 'package:flutter/material.dart';
import '../models/product.dart';
import 'home_screen.dart';
import 'product_detail_screen.dart';
import 'cart_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  Product? _selectedProduct;

  void _onProductTap(Product product) {
    setState(() {
      _selectedProduct = product;
      _currentIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final primary = Colors.blue.shade900;
    final screens = [
      HomeScreen(onProductTap: _onProductTap),
      ProductDetailScreen(product: _selectedProduct),
      const CartScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        selectedItemColor: primary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'Product Detail',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}
