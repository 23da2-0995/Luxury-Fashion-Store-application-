import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/product.dart';

class OrderService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> placeOrder({
    required List<CartItem> cartItems,
    required String deliveryAddress,
    required String paymentMethod,
    required String deliveryType,
  }) async {
    String uid = _auth.currentUser!.uid;
    double total = cartItems.fold(0, (sum, item) => sum + item.totalPrice);

    DocumentReference orderRef = _db.collection('orders').doc();

    Map<String, dynamic> orderData = {
      'orderId': orderRef.id,
      'userId': uid,
      'items': cartItems.map((item) => {
        'productId': item.product.id,
        'name': item.product.name,
        'price': item.product.price,
        'quantity': item.quantity,
        'totalPrice': item.totalPrice,
        'image': item.product.images.isNotEmpty
            ? item.product.images.first
            : '',
      }).toList(),
      'totalAmount': total,
      'deliveryAddress': deliveryAddress,
      'paymentMethod': paymentMethod,
      'deliveryType': deliveryType,
      'status': 'Processing',
      'createdAt': DateTime.now().toIso8601String(),
    };

    // Save to global orders collection
    await orderRef.set(orderData);

    // Also save under user's orders for easy retrieval
    await _db
        .collection('users')
        .doc(uid)
        .collection('orders')
        .doc(orderRef.id)
        .set(orderData);
  }

  Future<List<Map<String, dynamic>>> getOrderHistory() async {
    String uid = _auth.currentUser!.uid;
    QuerySnapshot snap = await _db
        .collection('users')
        .doc(uid)
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .get();
    return snap.docs
        .map((doc) => doc.data() as Map<String, dynamic>)
        .toList();
  }
}