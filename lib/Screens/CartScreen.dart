import 'package:demo_2/Custom/CartItem.dart';
import 'package:demo_2/Providers/CartProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    var providerObject = context.read<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Your Cart",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF123B63),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Consumer<CartProvider>(
        builder: (context, cartProvider, child) {
          final cartItems = cartProvider.cartModel?.cartItems;

          if (cartItems == null) {
            providerObject.getCartProvider();

            return const Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: cartItems.length,
            itemBuilder: (context, index) {
              return CartItem(cartItem: cartItems[index]);
            },
          );
        },
      ),
    );
  }
}
