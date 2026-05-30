import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Get all products
  Future<List<Product>> getAllProducts() async {
    QuerySnapshot snap = await _db.collection('products').get();
    return snap.docs.map((doc) => Product.fromFirestore(
      doc.data() as Map<String, dynamic>, doc.id,
    )).toList();
  }

  // Get products by category
  Future<List<Product>> getProductsByCategory(String category) async {
    QuerySnapshot snap = await _db
        .collection('products')
        .where('category', isEqualTo: category)
        .get();
    return snap.docs.map((doc) => Product.fromFirestore(
      doc.data() as Map<String, dynamic>, doc.id,
    )).toList();
  }

  // Get only new arrivals
  Future<List<Product>> getNewArrivals() async {
    QuerySnapshot snap = await _db
        .collection('products')
        .where('isNew', isEqualTo: true)
        .get();
    return snap.docs.map((doc) => Product.fromFirestore(
      doc.data() as Map<String, dynamic>, doc.id,
    )).toList();
  }
}