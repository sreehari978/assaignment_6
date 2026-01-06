
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> items = [];

  // ignore: non_constant_identifier_names
  List<CartItem> get Items => items;

  void addToCart(Product product) {
    final index = items.indexWhere((e) => e.product.id == product.id);
    if (index >= 0) {
      items[index].quantity++;
    } else {
      items.add(CartItem(product, 1));
    }
    notifyListeners();
  }

  void increaseQty(int index) {
    items[index].quantity++;
    notifyListeners();
  }

  void decreaseQty(int index) {
    if (items[index].quantity > 1) {
      items[index].quantity--;
    } else {
      items.removeAt(index);
    }
    notifyListeners();
  }

  double get totalPrice =>
      items.fold(0, (sum, item) => sum + item.product.price * item.quantity);
}
class CartItem {
  Product product;
  int quantity;

  CartItem(this.product, this.quantity);
}
class Product {
  final int id;
  final String name;
  final double price;

  Product(this.id, this.name, this.price);
}


