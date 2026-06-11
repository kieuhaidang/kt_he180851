import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_list_screen.dart';

class HomeScreen extends StatelessWidget {
  final void Function(Product)? onProductTap;

  const HomeScreen({super.key, this.onProductTap});

  @override
  Widget build(BuildContext context) {
    return ProductListScreen(onProductTap: onProductTap);
  }
}
