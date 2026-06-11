import 'package:flutter/material.dart';
import '../Entities/product.dart';
import '../Repository/product_dao.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductDAO _productDAO = ProductDAO();

  int _currentIndex = 0;
  Product? _selectedProduct;
  String _searchQuery = '';

  int get currentIndex => _currentIndex;
  Product? get selectedProduct => _selectedProduct;
  String get searchQuery => _searchQuery;

  // Initialized with first product by default for the detail page, or null
  ProductViewModel() {
    final list = _productDAO.getAllProduct();
    if (list.isNotEmpty) {
      _selectedProduct = list.first;
    }
  }

  List<Product> get products {
    if (_searchQuery.isEmpty) {
      return _productDAO.getAllProduct();
    } else {
      return _productDAO.findProductByName(_searchQuery);
    }
  }

  void setTab(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void selectProduct(Product product) {
    _selectedProduct = product;
    _currentIndex = 1; // Switch to Product Detail tab
    notifyListeners();
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }
}
