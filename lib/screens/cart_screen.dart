

import 'package:assaignment_6/models/cart_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (_, i) => ListTile(
                title: Text(cart.items[i].product.name),
                subtitle: Text("₹${cart.items[i].product.price}"),
                trailing: QuantityWidget(index: i),
              ),
            ),
          ),
          Text("Total: ₹${cart.totalPrice}",
              style: const TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}

class QuantityWidget extends StatefulWidget {
  final int index;
  const QuantityWidget({super.key, required this.index});

  @override
  State<QuantityWidget> createState() => QuantityWidgetState();
}

class QuantityWidgetState extends State<QuantityWidget> {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(onPressed: () {
          setState(() => cart.decreaseQty(widget.index));
        }, icon: const Icon(Icons.remove)),
        IconButton(onPressed: () {
          setState(() => cart.increaseQty(widget.index));
        }, icon: const Icon(Icons.add)),
      ],
    );
  }
}
