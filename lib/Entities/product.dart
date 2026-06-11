// ignore_for_file: non_constant_identifier_names

class Product {
  final String id;
  final String Name;
  final String description;
  final double price;
  final double discountPercen;
  final String image;

  Product({
    required this.id,
    required this.Name,
    required this.description,
    required this.price,
    required this.discountPercen,
    required this.image,
  });

  // Getter to support lowercase 'name' accessed in user's code
  String get name => Name;

  // Getter to calculate original price from price and discount percentage
  double get originalPrice {
    if (discountPercen <= 0) return price;
    return price / (1 - (discountPercen / 100));
  }
}
