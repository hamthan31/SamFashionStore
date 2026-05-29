// lib/constants/mock_data.dart
import '../models/product_model.dart';

class MockData {
  // Using picsum for placeholder images - categorized by color/style
  static const String _baseImgDress =
      'https://images.unsplash.com/photo-1601311787082-84aba57f49df?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgJacket1 =
      'https://images.unsplash.com/photo-1652253010064-cfb5bf45a49a?q=80&w=764&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgJacket2 =
      'https://images.unsplash.com/photo-1555583743-991174c11425?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgBag1 =
      'https://images.unsplash.com/photo-1646243371362-f4261325d031?q=80&w=764&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgBag2 =
      'https://images.unsplash.com/photo-1713425887052-24b34c2ab32f?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgBag3 =
      'https://images.unsplash.com/photo-1566150902887-9679ecc155ba?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgShoe1 =
      'https://images.unsplash.com/photo-1590009891660-19c91bd0c265?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgShoe2 =
      'https://images.unsplash.com/photo-1629439612315-b69e9236c8e1?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgShoe3 =
      'https://images.unsplash.com/photo-1676379760823-ebf91f45de0b?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgJeans1 =
      'https://plus.unsplash.com/premium_photo-1707816501018-374d16445f63?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgJeans2 =
      'https://images.unsplash.com/photo-1687825499230-3f06de41f015?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgJeans3 =
      'https://images.unsplash.com/photo-1714143136372-ddaf8b606da7?q=80&w=880&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgJeans4 =
      'https://images.unsplash.com/photo-1664645477379-6be053fca022?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
  static const String _baseImgSet =
      'https://images.unsplash.com/photo-1738651875562-5fa20d3149b1?q=80&w=764&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';

  static final List<Product> allProducts = [
    // DRESSES
    const Product(
      id: 'd1',
      name: 'The Denim Midi Pinafore Dress',
      description:
          'A chic denim midi pinafore dress with a structured bodice and flattering midi length. Perfect for layering over shirts or wearing solo for a summer look.',
      price: 89.99,
      originalPrice: 129.99,
      rating: 4.8,
      reviewCount: 127,
      category: 'Dresses',
      imageUrl: _baseImgDress,
      isNew: true,
      discountPercent: 33,
    ),
    const Product(
      id: 'd2',
      name: 'Asymmetrical Knit Bell-Sleeve Lounge Set',
      description:
          'A stylish asymmetrical knit set featuring a bell-sleeve top and matching flared trousers. Ultra-comfortable with a fashion-forward silhouette.',
      price: 45.99,
      rating: 4.8,
      reviewCount: 120,
      category: 'Dresses',
      imageUrl: _baseImgSet,
      isNew: true,
    ),

    // JACKETS
    const Product(
      id: 'j1',
      name: "Men's Varsity Bomber Jacket",
      description:
          "This classic men's varsity bomber jacket features a maroon and white color-block design with classic striped ribbed trim. A timeless streetwear staple.",
      price: 199.99,
      rating: 4.7,
      reviewCount: 99,
      category: 'Jackets',
      imageUrl: _baseImgJacket1,
      isNew: false,
    ),
    const Product(
      id: 'j2',
      name: "Men's Utilitarian Denim Jacket",
      description:
          'A rugged utilitarian denim jacket with cargo-style pockets and a relaxed fit. Built for the streets, designed for style.',
      price: 79.99,
      rating: 4.6,
      reviewCount: 89,
      category: 'Jackets',
      imageUrl: _baseImgJacket2,
      isNew: false,
    ),

    // ACCESSORIES (Bags)
    const Product(
      id: 'a1',
      name: "The 'Heirloom' Monogram Top Handle Satchel",
      description:
          'A sophisticated top-handle satchel featuring a heritage monogram canvas and rich brown leather trims. The perfect work-to-weekend bag.',
      price: 159.99,
      rating: 4.9,
      reviewCount: 152,
      category: 'Accessories',
      imageUrl: _baseImgBag1,
      isNew: true,
    ),
    const Product(
      id: 'a2',
      name: 'Letter Embossed Square Bag',
      description:
          'A sleek navy structured square bag. Effortlessly elegant for any occasion.',
      price: 129.99,
      rating: 4.8,
      reviewCount: 128,
      category: 'Accessories',
      imageUrl: _baseImgBag2,
      isNew: false,
    ),
    const Product(
      id: 'a3',
      name: 'Love-Geometric Graphic Twist Lock Chain Square Bag',
      description:
          'A striking geometric black chain bag with a silver twist-lock clasp. Bold, modern, and unforgettable.',
      price: 199.99,
      rating: 4.8,
      reviewCount: 22,
      category: 'Accessories',
      imageUrl: _baseImgBag3,
      isNew: false,
    ),

    // SHOES
    const Product(
      id: 's1',
      name: 'Autumn White Sneakers for Women',
      description:
          'Clean and versatile platform white sneakers with tan accent stripes. A wardrobe essential that pairs with everything.',
      price: 49.99,
      rating: 4.9,
      reviewCount: 191,
      category: 'Shoes',
      imageUrl: _baseImgShoe1,
      isNew: false,
    ),
    const Product(
      id: 's2',
      name: 'Kensington Derbies - Louis Vuitton',
      description:
          'Premium derby shoes with the iconic LV monogram insole. Understated luxury for the discerning gentleman.',
      price: 159.99,
      rating: 4.6,
      reviewCount: 101,
      category: 'Shoes',
      imageUrl: _baseImgShoe2,
      isNew: false,
    ),
    const Product(
      id: 's3',
      name: 'Classic High-Top Canvas Sneakers',
      description:
          'A timeless high-top canvas sneaker in classic black and white. Iconic style that never goes out of fashion.',
      price: 59.99,
      rating: 4.8,
      reviewCount: 51,
      category: 'Shoes',
      imageUrl: _baseImgShoe3,
      isNew: false,
    ),

    // BOTTOMS
    const Product(
      id: 'b1',
      name: 'Tween Girls Y2K Stonewashed Baggy Denim',
      description:
          'Ultra-trendy Y2K inspired baggy denim. Make a statement wherever you go.',
      price: 29.99,
      rating: 4.5,
      reviewCount: 171,
      category: 'Bottoms',
      imageUrl: _baseImgJeans1,
      isNew: true,
    ),
    const Product(
      id: 'b2',
      name: 'Wide Leg Sweatpants',
      description:
          'Oversized wide-leg sweatpants in olive green. The ultimate comfort-meets-style bottom for lounging or street styling.',
      price: 39.99,
      rating: 4.6,
      reviewCount: 76,
      category: 'Bottoms',
      imageUrl: _baseImgJeans2,
      isNew: false,
    ),
    const Product(
      id: 'b3',
      name: "Men's Comfort Stretch Straight Fit Jeans",
      description:
          'Classic straight-fit jeans in a versatile mid-blue wash. Stretch fabric for all-day comfort and a clean, tailored look.',
      price: 19.99,
      rating: 4.7,
      reviewCount: 245,
      category: 'Bottoms',
      imageUrl: _baseImgJeans3,
      isNew: false,
    ),
    const Product(
      id: 'b4',
      name: 'Baggy Fit Black and White Set',
      description:
          'A bold Y2K-inspired baggy denim and oversized jersey set. High-impact street style for the fashion-forward.',
      price: 95.99,
      rating: 4.5,
      reviewCount: 50,
      category: 'Bottoms',
      imageUrl: _baseImgJeans4,
      isNew: true,
    ),
  ];

  static List<Product> getByCategory(String category) {
    return allProducts.where((p) => p.category == category).toList();
  }

  static List<Product> getFeatured() {
    return allProducts.take(6).toList();
  }

  static const List<Map<String, dynamic>> categories = [
    {'name': 'Dresses', 'icon': '👗'},
    {'name': 'Jackets', 'icon': '🧥'},
    {'name': 'Bottoms', 'icon': '👖'},
    {'name': 'Accessories', 'icon': '👜'},
    {'name': 'Shoes', 'icon': '👟'},
  ];
}
