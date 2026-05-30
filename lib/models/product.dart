class Product {
  final String id;
  final String name;
  final double price;
  final double? originalPrice;
  final String description;
  final String category;
  final String size;
  final List<String> images;
  final List<String> colors;
  final List<String> sizes;
  final bool isNew;
  final String? badge;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.originalPrice,
    required this.description,
    required this.category,
    required this.size,
    required this.images,
    this.colors = const [],
    this.sizes = const [],
    this.isNew = false,
    this.badge,
  });

  factory Product.fromFirestore(Map<String, dynamic> data, String id) {
    return Product(
      id: id,
      name: data['name']?.toString() ?? '',
      price: (data['price'] as num).toDouble(),
      originalPrice: data['originalPrice'] != null
          ? (data['originalPrice'] as num).toDouble()
          : null,
      description: data['description']?.toString() ?? '',
      category: data['category']?.toString() ?? '',
      size: data['defaultSize']?.toString() ?? 'M',
      images: data['images'] != null
          ? List<String>.from(
              (data['images'] as List).map((e) => e.toString()))
          : [],
      colors: data['colors'] != null
          ? List<String>.from(
              (data['colors'] as List).map((e) => e.toString()))
          : [],
      sizes: data['sizes'] != null
          ? List<String>.from(
              (data['sizes'] as List).map((e) => e.toString()))
          : [],
      isNew: data['isNew'] == true,
      badge: data['badge']?.toString(),
    );
  }
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  double get totalPrice => product.price * quantity;
}

class Announcement {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final String? badge;
  final String timeAgo;
  final bool isRead;

  Announcement({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    this.badge,
    required this.timeAgo,
    this.isRead = false,
  });
}