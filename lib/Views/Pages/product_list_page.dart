import 'package:flutter/material.dart';
import 'package:kt_he182022/Entities/product.dart';
import 'package:kt_he182022/Repository/product_dao.dart';
import 'package:kt_he182022/Views/pages/product_detail_page.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final ProductDAO _productDAO = ProductDAO();
  final TextEditingController _searchController = TextEditingController();
  late List<Product> _products;
  Product? _selectedProduct;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _products = _productDAO.getAllProduct();
    if (_products.isNotEmpty) {
      _selectedProduct = _products.first;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _searchProduct(String value) {
    setState(() {
      _products = value.trim().isEmpty
          ? _productDAO.getAllProduct()
          : _productDAO.findProductByName(value);
    });
  }

  void _openProductDetail(Product product) {
    FocusScope.of(context).unfocus();
    setState(() {
      _selectedProduct = product;
      _selectedIndex = 1;
    });
  }

  int _columnCount(BoxConstraints constraints, Orientation orientation) {
    final bool compact = constraints.maxWidth <= 500;

    if (compact && orientation == Orientation.portrait) {
      return 1;
    }
    if (compact && orientation == Orientation.landscape) {
      return 2;
    }
    if (orientation == Orientation.portrait) {
      return 2;
    }
    return 3;
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildProductPage(),
      ProductDetailPage(product: _selectedProduct),
      const _PlaceholderPage(icon: Icons.shopping_cart_outlined, title: 'Cart'),
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text(
          _selectedIndex == 1 ? 'Product Detail' : 'Products',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description_outlined),
            activeIcon: Icon(Icons.description),
            label: 'Product Detail',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
        ],
      ),
    );
  }

  Widget _buildProductPage() {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: _searchProduct,
              decoration: InputDecoration(
                hintText: 'Search product',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final orientation = MediaQuery.orientationOf(context);
                final columns = _columnCount(constraints, orientation);

                if (_products.isEmpty) {
                  return const Center(child: Text('No products found'));
                }

                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: columns == 1 ? 2.8 : 0.82,
                  ),
                  itemCount: _products.length,
                  itemBuilder: (context, index) {
                    final product = _products[index];
                    return _ProductCard(
                      product: product,
                      horizontal: columns == 1,
                      onTap: () => _openProductDetail(product),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.product,
    required this.horizontal,
    required this.onTap,
  });

  final Product product;
  final bool horizontal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final oldPrice = product.originalPrice;
    final hasDiscount = oldPrice > product.price;
    final discountPercent = hasDiscount
        ? (((oldPrice - product.price) / oldPrice) * 100).round()
        : 0;
    final image = _ProductImage(
      imagePath: product.image,
      height: horizontal ? double.infinity : 140,
      width: horizontal ? 120 : double.infinity,
    );

    final info = Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: horizontal
            ? MainAxisAlignment.center
            : MainAxisAlignment.start,
        children: [
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          hasDiscount
              ? Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      '\$${oldPrice.toStringAsFixed(0)}',
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 13,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    Text(
                      '\$${product.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                )
              : Text(
                  '\$${product.price.toStringAsFixed(0)}',
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
          const SizedBox(height: 8),
          Text(
            product.description,
            maxLines: horizontal ? 2 : 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.grey.shade700, height: 1.25),
          ),
        ],
      ),
    );

    return Material(
      color: Colors.white,
      elevation: 2,
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            horizontal
                ? Row(
                    children: [
                      image,
                      Expanded(child: info),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      image,
                      Expanded(child: info),
                    ],
                  ),
            if (hasDiscount)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '-$discountPercent%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  const _ProductImage({
    required this.imagePath,
    required this.height,
    required this.width,
  });

  final String? imagePath;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null && imagePath!.trim().isNotEmpty;

    return Container(
      height: height,
      width: width,
      color: const Color(0xFFE3F2FD), // Colors.blue.shade50
      child: hasImage
          ? Image.asset(
              imagePath!,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const _ImagePlaceholder();
              },
            )
          : const _ImagePlaceholder(),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Icon(Icons.image_outlined, color: Colors.blue, size: 44),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 56, color: Colors.blue),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
