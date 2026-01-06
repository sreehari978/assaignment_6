import 'package:assaignment_6/models/cart_item.dart';
import 'package:assaignment_6/screens/cart_screen.dart';
import 'package:assaignment_6/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final products = [
    Product(1, "Laptop", 40000),
    Product(2, "Phone", 35000),
    Product(3, "Headphones", 2000),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (_, i) => ListTile(
          title: Text(products[i].name),
          subtitle: Text("₹${products[i].price}"),
          trailing: ElevatedButton(
            onPressed: () => cart.addToCart(products[i]),
            child: const Text("Add"),
          ),
        ),
      ),
    );
  }
}

