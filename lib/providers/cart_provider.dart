import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice => _items.fold(0, (sum, item) => sum + item.totalPrice);

  // Reference to current user's cart in Firestore
  CollectionReference? get _cartRef {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _db.collection('users').doc(uid).collection('cart');
  }

  // Call this once after login to load cart from Firestore
  Future<void> loadCartFromFirestore() async {
    final ref = _cartRef;
    if (ref == null) return;

    try {
      final snapshot = await ref.get();
      _items.clear();
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final product = Product(
          id: data['productId'],
          name: data['name'],
          price: (data['price'] as num).toDouble(),
          description: '',
          category: data['category'] ?? '',
          size: data['size'] ?? 'M',
          images: [data['image'] ?? ''],
        );
        _items.add(CartItem(product: product, quantity: data['quantity']));
      }
      notifyListeners();
    } catch (e) {
      // If Firestore load fails, continue with empty cart
    }
  }

  // Save a single item to Firestore
  Future<void> _saveItemToFirestore(CartItem item) async {
    final ref = _cartRef;
    if (ref == null) return;
    await ref.doc(item.product.id).set({
      'productId': item.product.id,
      'name': item.product.name,
      'price': item.product.price,
      'quantity': item.quantity,
      'category': item.product.category,
      'size': item.product.size,
      'image': item.product.images.isNotEmpty ? item.product.images.first : '',
    });
  }

  // Delete a single item from Firestore
  Future<void> _deleteItemFromFirestore(String productId) async {
    final ref = _cartRef;
    if (ref == null) return;
    await ref.doc(productId).delete();
  }

  void addToCart(Product product) {
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id,
    );
    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();

    // Save to Firestore in background
    final item = _items.firstWhere((i) => i.product.id == product.id);
    _saveItemToFirestore(item);
  }

  void removeFromCart(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();

    // Remove from Firestore in background
    _deleteItemFromFirestore(productId);
  }

  void updateQuantity(String productId, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
        _deleteItemFromFirestore(productId);
      } else {
        _items[index].quantity = quantity;
        _saveItemToFirestore(_items[index]);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();

    // Clear entire cart from Firestore
    final ref = _cartRef;
    if (ref == null) return;
    ref.get().then((snapshot) {
      for (var doc in snapshot.docs) {
        doc.reference.delete();
      }
    });
  }

  String formatLKR(double amount) {
    final formatted = amount
        .toStringAsFixed(2)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
    return 'Rs. $formatted';
  }
}