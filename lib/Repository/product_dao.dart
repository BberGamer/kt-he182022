import '../Entities/product.dart';

class ProductDAO {
  final List<Product> _products = [
    Product(
      id: '1',
      Name: 'iPhone 17',
      description:
          'Mang gam màu xanh dương thanh lịch và cuốn hút, iPhone 17 Blue tạo nên vẻ ngoài trẻ trung nhưng vẫn đầy cao cấp. Thiết kế tinh tế kết hợp hiệu năng mạnh mẽ giúp bạn nổi bật trong mọi khoảnh khắc, từ công việc đến giải trí.',
      price: 999.00,
      discountPercen: 10.0,
      image: 'assets/images/iphone17-blue.jpg',
    ),
    Product(
      id: '2',
      Name: 'iPhone 17',
      description:
          'iPhone 17 White sở hữu sắc trắng tinh khôi, mang đến vẻ đẹp tối giản và sang trọng vượt thời gian. Đây là lựa chọn hoàn hảo cho những ai yêu thích sự thanh lịch, hiện đại và phong cách tinh tế trong từng chi tiết.',
      price: 899.00,
      discountPercen: 10.0,
      image: 'assets/images/iphone-white.jpg',
    ),
    Product(
      id: '3',
      Name: 'iPhone 17',
      description:
          'Sở hữu gam màu hồng nhẹ nhàng nhưng không kém phần nổi bật, iPhone 17 Pink mang đến cảm giác trẻ trung và thời thượng. Một lựa chọn lý tưởng dành cho những ai muốn thể hiện cá tính riêng với vẻ đẹp mềm mại nhưng đầy cuốn hút.',
      price: 1200.00,
      discountPercen: 5.0,
      image: 'assets/images/iphone-17.jpg',
    ),
  ];

  List<Product> getAllProduct() {
    return _products;
  }

  List<Product> findProductByName(String name) {
    return _products
        .where(
          (product) => product.Name.toLowerCase().contains(name.toLowerCase()),
        )
        .toList();
  }
}
