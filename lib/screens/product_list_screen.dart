import 'package:flutter/material.dart';
import '../dao/product_dao.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/product_list_item.dart';

class ProductListScreen extends StatefulWidget {
  final void Function(Product)? onProductTap;

  const ProductListScreen({super.key, this.onProductTap});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final _dao = ProductDAO();
  final _searchController = TextEditingController();
  List<Product> _products = [];

  @override
  void initState() {
    super.initState();
    _products = _dao.getAllProduct();
  }

  void _onSearch(String value) {
    setState(() {
      _products = value.trim().isEmpty
          ? _dao.getAllProduct()
          : _dao.findProductByName(value);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = Colors.blue.shade900;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primary,
        centerTitle: true,
        title: const Text(
          'Product',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearch,
              decoration: InputDecoration(
                hintText: 'Tìm kiếm sản phẩm...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 500;
                final orientation = MediaQuery.of(context).orientation;
                final isPortrait = orientation == Orientation.portrait;

                if (!isWide && isPortrait) return _buildListView();

                final crossAxisCount = (isWide && !isPortrait) ? 3 : 2;
                return _buildGridView(crossAxisCount);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListView() {
    if (_products.isEmpty) return _emptyState();
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: _products.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, i) => GestureDetector(
        onTap: () => widget.onProductTap?.call(_products[i]),
        child: ProductListItem(product: _products[i]),
      ),
    );
  }

  Widget _buildGridView(int crossAxisCount) {
    if (_products.isEmpty) return _emptyState();
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.72,
      ),
      itemCount: _products.length,
      itemBuilder: (_, i) => GestureDetector(
        onTap: () => widget.onProductTap?.call(_products[i]),
        child: ProductCard(product: _products[i]),
      ),
    );
  }

  Widget _emptyState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 64, color: Colors.grey),
          SizedBox(height: 12),
          Text('Không tìm thấy sản phẩm', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
