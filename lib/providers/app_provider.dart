// lib/providers/app_provider.dart
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';
import '../models/cart_item_model.dart';
import '../constants/mock_data.dart';

class AppProvider extends ChangeNotifier {
  AppProvider() {
    _checkCurrentUser();
    fetchProducts();
  }

  // ─── Auth State ───────────────────────────────────────────────────────────
  bool _isLoggedIn = false;
  String _userName = '';
  String _userEmail = '';

  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userEmail => _userEmail;

  void _checkCurrentUser() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      _isLoggedIn = true;
      _userEmail = user.email ?? '';
      _userName = user.displayName ?? user.email?.split('@').first ?? 'User';
      
      // Async profile fetch from Firestore
      FirebaseFirestore.instance.collection('users').doc(user.uid).get().then((doc) {
        if (doc.exists) {
          _userName = doc.data()?['name'] ?? _userName;
          notifyListeners();
        }
      }).catchError((e) {
        debugPrint('Firestore read user profile error: $e');
      });
      
      // Fetch order history for current user
      fetchOrderHistory();
    }
  }

  Future<String?> login(String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user != null) {
        try {
          final doc = await FirebaseFirestore.instance.collection('users').doc(credential.user!.uid).get();
          _userName = doc.data()?['name'] ?? email.split('@').first;
        } catch (e) {
          debugPrint('Firestore read error: $e');
          _userName = email.split('@').first; // Fallback
        }
        _isLoggedIn = true;
        _userEmail = email;
        notifyListeners();
        
        // Load orders immediately
        fetchOrderHistory();
        return null;
      }
      return 'Login failed for an unknown reason.';
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Authentication error.';
    } catch (e) {
      debugPrint('Login error: $e');
      return 'An unexpected error occurred.';
    }
  }

  Future<String?> register(String name, String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (credential.user != null) {
        try {
          await FirebaseFirestore.instance.collection('users').doc(credential.user!.uid).set({
            'name': name,
            'email': email,
            'createdAt': FieldValue.serverTimestamp(),
          });
        } catch (e) {
          debugPrint('Firestore write error: $e');
        }
        
        _isLoggedIn = true;
        _userName = name;
        _userEmail = email;
        notifyListeners();
        
        // Load orders (should be empty but initializes state)
        fetchOrderHistory();
        return null;
      }
      return 'Registration failed for an unknown reason.';
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Authentication error.';
    } catch (e) {
      debugPrint('Register error: $e');
      return 'An unexpected error occurred.';
    }
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    _isLoggedIn = false;
    _userName = '';
    _userEmail = '';
    _orders = [];
    notifyListeners();
  }

  // ─── Products (Firestore) ──────────────────────────────────────────────────
  List<Product> _products = [];
  List<Product> get products => _products;
  bool _isLoadingProducts = false;
  bool get isLoadingProducts => _isLoadingProducts;

  Future<void> fetchProducts() async {
    _isLoadingProducts = true;
    notifyListeners();
    try {
      final snapshot = await FirebaseFirestore.instance.collection('products').get();
      if (snapshot.docs.isEmpty) {
        // Seeding database with initial mock products
        for (var product in MockData.allProducts) {
          await FirebaseFirestore.instance
              .collection('products')
              .doc(product.id)
              .set(product.toMap());
        }
        _products = List.from(MockData.allProducts);
      } else {
        _products = snapshot.docs
            .map((doc) => Product.fromMap(doc.data(), doc.id))
            .toList();
      }
    } catch (e) {
      debugPrint('Error fetching products from Firestore: $e');
      // Offline or permission issue fallback
      _products = List.from(MockData.allProducts);
    } finally {
      _isLoadingProducts = false;
      notifyListeners();
    }
  }

  // ─── Favorites ────────────────────────────────────────────────────────────
  final Set<String> _favoriteIds = {};

  Set<String> get favoriteIds => _favoriteIds;

  bool isFavorite(String productId) => _favoriteIds.contains(productId);

  void toggleFavorite(String productId) {
    if (_favoriteIds.contains(productId)) {
      _favoriteIds.remove(productId);
    } else {
      _favoriteIds.add(productId);
    }
    notifyListeners();
  }

  // ─── Cart ─────────────────────────────────────────────────────────────────
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => List.unmodifiable(_cartItems);

  int get cartCount =>
      _cartItems.fold(0, (acc, item) => acc + item.quantity);

  double get cartSubtotal =>
      _cartItems.fold(0.0, (acc, item) => acc + item.totalPrice);

  double get shippingFee => cartSubtotal > 100 ? 0.0 : 9.99;

  double get cartTotal => cartSubtotal + shippingFee;

  void addToCart(Product product, String size) {
    final existingIndex = _cartItems.indexWhere(
      (item) =>
          item.product.id == product.id && item.selectedSize == size,
    );

    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity++;
    } else {
      _cartItems.add(CartItem(product: product, selectedSize: size));
    }
    notifyListeners();
  }

  void removeFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  void updateQuantity(int index, int delta) {
    final newQty = _cartItems[index].quantity + delta;
    if (newQty <= 0) {
      _cartItems.removeAt(index);
    } else {
      _cartItems[index].quantity = newQty;
    }
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  // ─── Orders (Firestore) ────────────────────────────────────────────────────
  List<Map<String, dynamic>> _orders = [];
  List<Map<String, dynamic>> get orders => _orders;
  bool _isLoadingOrders = false;
  bool get isLoadingOrders => _isLoadingOrders;

  Future<void> fetchOrderHistory() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _orders = [];
      notifyListeners();
      return;
    }

    _isLoadingOrders = true;
    notifyListeners();

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('orders')
          .where('userId', isEqualTo: user.uid)
          .orderBy('createdAt', descending: true)
          .get();

      _orders = snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();
    } catch (e) {
      debugPrint('Error fetching orders with sorting: $e');
      // Fallback query (if index hasn't been created yet)
      try {
        final snapshot = await FirebaseFirestore.instance
            .collection('orders')
            .where('userId', isEqualTo: user.uid)
            .get();
            
        _orders = snapshot.docs.map((doc) {
          final data = doc.data();
          data['id'] = doc.id;
          return data;
        }).toList();
        
        // Sort in memory
        _orders.sort((a, b) {
          final aTime = a['createdAt'] as Timestamp?;
          final bTime = b['createdAt'] as Timestamp?;
          if (aTime == null || bTime == null) return 0;
          return bTime.compareTo(aTime);
        });
      } catch (e2) {
        debugPrint('Fallback order fetch failed: $e2');
      }
    } finally {
      _isLoadingOrders = false;
      notifyListeners();
    }
  }

  Future<String?> placeOrder({
    required String name,
    required String email,
    required String phone,
    required String address,
    required String city,
    required String zip,
    required String country,
    required String paymentMethod,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      debugPrint('Cannot place order: user is not authenticated.');
      return null;
    }

    if (_cartItems.isEmpty) {
      debugPrint('Cannot place order: cart is empty.');
      return null;
    }

    try {
      final orderData = {
        'userId': user.uid,
        'customerName': name,
        'customerEmail': email,
        'customerPhone': phone,
        'shippingAddress': {
          'address': address,
          'city': city,
          'zip': zip,
          'country': country,
        },
        'paymentMethod': paymentMethod,
        'items': _cartItems.map((item) => {
          'productId': item.product.id,
          'productName': item.product.name,
          'price': item.product.price,
          'imageUrl': item.product.imageUrl,
          'selectedSize': item.selectedSize,
          'quantity': item.quantity,
        }).toList(),
        'subtotal': cartSubtotal,
        'shippingFee': shippingFee,
        'total': cartTotal,
        'createdAt': FieldValue.serverTimestamp(),
        'status': 'Pending',
      };

      final docRef = await FirebaseFirestore.instance.collection('orders').add(orderData);
      clearCart();
      
      // Async refresh orders after placing a new one
      fetchOrderHistory();
      
      return docRef.id;
    } catch (e) {
      debugPrint('Error placing order: $e');
      return null;
    }
  }

  // ─── Search ───────────────────────────────────────────────────────────────
  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}
