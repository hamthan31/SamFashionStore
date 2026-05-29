// lib/constants/app_constants.dart
import 'package:flutter/material.dart';

class AppColors {
  // Primary palette
  static const Color primary = Color(0xFF1A1A1A);
  static const Color primaryLight = Color(0xFF2D2D2D);
  static const Color accent = Color(0xFFE63946);
  static const Color accentSecondary = Color(0xFFFF6B6B);

  // Hero gradient (matches design's pink-to-blue banner)
  static const Color heroStart = Color(0xFFE91E8C);
  static const Color heroEnd = Color(0xFF3B5BDB);

  // Neutrals
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF8F8F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBg = Color(0xFFF5F5F5);
  static const Color divider = Color(0xFFEEEEEE);

  // Text
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textHint = Color(0xFF999999);

  // Status
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFE63946);

  // Badge colors
  static const Color badgeNew = Color(0xFF3B5BDB);
  static const Color badgeSale = Color(0xFFE63946);

  // Dark footer
  static const Color footer = Color(0xFF1A1A2E);
}

class AppSizes {
  // Padding
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;

  // Border radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;
  static const double radiusFull = 100.0;

  // Icon sizes
  static const double iconS = 18.0;
  static const double iconM = 24.0;
  static const double iconL = 32.0;

  // Card heights
  static const double productCardHeight = 280.0;
  static const double categoryCardSize = 90.0;
  static const double heroHeight = 200.0;
}

class AppStrings {
  static const String appName = 'Sam Fashion Store';
  static const String tagline = 'Welcome to your premium fashion destination';
  static const String heroTitle = 'Summer Collection 2026';
  static const String heroSubtitle =
      'Discover the latest trends in fashion.\nPremium quality, Unbeatable prices.';
  static const String shopNow = 'Shop Now';
  static const String viewAll = 'view all →';
  static const String addToCart = 'Add to Cart';
  static const String buyNow = 'Buy Now';
  static const String orderCompleted = 'Order Completed!';
}
