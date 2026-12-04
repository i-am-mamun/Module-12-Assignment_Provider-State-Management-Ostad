import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CartItem {
  const CartItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  int get total => product.price * quantity;
}

class CartProvider extends ChangeNotifier {
  static const discountThreshold = 2000;

  final Map<String, CartItem> _items = {};
  String _searchQuery = '';
  String _selectedCategory = 'All';

  List<CartItem> get items => List.unmodifiable(_items.values);
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  List<String> get categories => [
    'All',
    ...Product.catalog.map((product) => product.category).toSet(),
  ];

  int get itemCount =>
      _items.values.fold(0, (total, item) => total + item.quantity);
  int get subtotal =>
      _items.values.fold(0, (total, item) => total + item.total);
  double get discount => subtotal > discountThreshold ? subtotal * 0.1 : 0;
  double get total => subtotal - discount;
  bool get isEmpty => _items.isEmpty;

  List<Product> get filteredProducts {
    final query = _searchQuery.trim().toLowerCase();
    return Product.catalog.where((product) {
      final matchesCategory =
          _selectedCategory == 'All' || product.category == _selectedCategory;
      final matchesQuery =
          query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.description.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void updateSearch(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void selectCategory(String category) {
    if (!categories.contains(category) || _selectedCategory == category) {
      return;
    }
    _selectedCategory = category;
    notifyListeners();
  }

  void addToCart(Product product) {
    final currentItem = _items[product.id];
    _items[product.id] = CartItem(
      product: product,
      quantity: (currentItem?.quantity ?? 0) + 1,
    );
    notifyListeners();
  }

  void decreaseQuantity(String productId) {
    final currentItem = _items[productId];
    if (currentItem == null) return;
    if (currentItem.quantity == 1) {
      _items.remove(productId);
    } else {
      _items[productId] = CartItem(
        product: currentItem.product,
        quantity: currentItem.quantity - 1,
      );
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    if (_items.remove(productId) != null) notifyListeners();
  }

  void clearCart() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}
