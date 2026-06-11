import '../models/product.dart';

class ProductDAO {
  static final ProductDAO _instance = ProductDAO._internal();
  factory ProductDAO() => _instance;
  ProductDAO._internal();

  final List<Product> _products = [
    Product(
      id: 1,
      name: 'Áo thun trắng',
      description: 'Áo thun cotton 100% thoáng mát',
      price: 250000,
      discountPercent: 10,
      image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSdxjcrFO2iCCwa6JvcnDpqaByLdsv04n_48e24YJmAw&s',
    ),
    Product(
      id: 2,
      name: 'Quần jeans xanh',
      description: 'Quần jeans denim co giãn 4 chiều',
      price: 450000,
      discountPercent: 20,
      image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR1wVlabk73qA4laws31K3CNAsHkooYog9uHF5GSjtPCg&s',
    ),
    Product(
      id: 3,
      name: 'Giày thể thao',
      description: 'Giày thể thao đế cao su chống trượt',
      price: 850000,
      discountPercent: 15,
      image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRujYzGC4478pjPPbM5ShzgA57bmLeZdYwPTw&s',
    ),
    Product(
      id: 4,
      name: 'Túi xách nữ',
      description: 'Túi xách da PU thời trang cao cấp',
      price: 320000,
      discountPercent: 5,
      image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQBhDnWaS_5O4CuMUV1ZPdWTDSYpTpyOcEsEg&s',
    ),
    Product(
      id: 5,
      name: 'Áo khoác denim',
      description: 'Áo khoác denim unisex phong cách',
      price: 550000,
      discountPercent: 25,
      image: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHDmPGPQYBGice9WaaCMX2BYKgah7bOw7qp-oZCXWLEA&s',
    ),
  ];

  List<Product> getAllProduct() {
    return List.unmodifiable(_products);
  }

  List<Product> findProductByName(String name) {
    final keyword = name.trim().toLowerCase();
    return _products
        .where((p) => p.name.toLowerCase().contains(keyword))
        .toList();
  }
}
