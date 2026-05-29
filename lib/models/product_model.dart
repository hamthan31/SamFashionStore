// lib/models/product_model.dart

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final double rating;
  final int reviewCount;
  final String category;
  final String imageUrl;
  final List<String> sizes;
  final bool isNew;
  final int? discountPercent;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.reviewCount,
    required this.category,
    required this.imageUrl,
    this.sizes = const ['XS', 'S', 'M', 'L', 'XL'],
    this.isNew = false,
    this.discountPercent,
  });

  double get discountAmount =>
      originalPrice != null ? originalPrice! - price : 0;

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'originalPrice': originalPrice,
      'rating': rating,
      'reviewCount': reviewCount,
      'category': category,
      'imageUrl': imageUrl,
      'sizes': sizes,
      'isNew': isNew,
      'discountPercent': discountPercent,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map, String id) {
    return Product(
      id: id,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      originalPrice: (map['originalPrice'] as num?)?.toDouble(),
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: (map['reviewCount'] as num?)?.toInt() ?? 0,
      category: map['category'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      sizes: List<String>.from(map['sizes'] ?? const ['XS', 'S', 'M', 'L', 'XL']),
      isNew: map['isNew'] ?? false,
      discountPercent: (map['discountPercent'] as num?)?.toInt(),
    );
  }
}
