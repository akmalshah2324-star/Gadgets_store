import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/order.dart';
import '../models/product.dart';
import 'cart_provider.dart';

class OrderProvider with ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  List<OrderItem> _orders = [];

  List<OrderItem> get orders => [..._orders];

  Future<void> fetchAndSetOrders() async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      final snapshot = await _db
          .collection('users')
          .doc(user.uid)
          .collection('orders')
          .orderBy('dateTime', descending: true)
          .get();
      
      final List<OrderItem> loadedOrders = [];
      for (var doc in snapshot.docs) {
        final data = doc.data();
        loadedOrders.add(OrderItem(
          id: doc.id,
          amount: (data['amount'] as num).toDouble(),
          dateTime: DateTime.parse(data['dateTime']),
          status: data['status'] ?? 'Pending',
          products: (data['products'] as List<dynamic>)
              .map((item) => CartItem(
                    product: Product(
                      id: item['id'],
                      name: item['title'],
                      price: (item['price'] as num).toDouble(),
                      imageUrl: '', 
                      description: '',
                      category: '',
                      brand: '',
                    ),
                    quantity: item['quantity'],
                  ))
              .toList(),
        ));
      }
      _orders = loadedOrders;
      notifyListeners();
    } catch (error) {
      rethrow;
    }
  }

  Future<void> addOrder(List<CartItem> cartProducts, double total) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final timestamp = DateTime.now();
    try {
      final response = await _db
          .collection('users')
          .doc(user.uid)
          .collection('orders')
          .add({
        'amount': total,
        'dateTime': timestamp.toIso8601String(),
        'status': 'Pending',
        'products': cartProducts
            .map((cp) => {
                  'id': cp.product.id,
                  'title': cp.product.name,
                  'quantity': cp.quantity,
                  'price': cp.product.price,
                })
            .toList(),
      });

      _orders.insert(
        0,
        OrderItem(
          id: response.id,
          amount: total,
          dateTime: timestamp,
          products: cartProducts,
        ),
      );
      notifyListeners();
    } catch (error) {
      rethrow;
    }
  }
}
