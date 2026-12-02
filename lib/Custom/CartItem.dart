import 'package:demo_2/Models/CartModel.dart';
import 'package:demo_2/Providers/CartProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartItem extends StatelessWidget {
  final CartItemModel cartItem;

  const CartItem({required this.cartItem, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            cartItem.image,
            width: 72,
            height: 78,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTraces) => Container(
              width: 72,
              height: 78,
              color: Colors.grey.shade200,
              child: const Icon(
                Icons.image_outlined,
                size: 30,
                color: Colors.grey,
              ),
            ),
          ),
        ),
        title: Text(
          cartItem.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            color: Color(0xFF252B33),
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            "\$${cartItem.price}",
            style: const TextStyle(
              color: Color(0xFF123B63),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints.tightFor(
                      width: 32,
                      height: 34,
                    ),
                    onPressed: () {
                      if (cartItem.quantity > 1) {
                        context.read<CartProvider>().updateCartProvider(
                          cartItemId: cartItem.id,
                          quantity: cartItem.quantity - 1,
                        );
                      }
                    },
                    icon: const Icon(Icons.remove, size: 16),
                  ),
                  Text(
                    "${cartItem.quantity}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints.tightFor(
                      width: 32,
                      height: 34,
                    ),
                    onPressed: () {
                      context.read<CartProvider>().updateCartProvider(
                        cartItemId: cartItem.id,
                        quantity: cartItem.quantity + 1,
                      );
                    },
                    icon: const Icon(Icons.add, size: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              visualDensity: VisualDensity.compact,
              constraints: const BoxConstraints.tightFor(width: 34, height: 34),
              onPressed: () {
                context.read<CartProvider>().deleteCartProvider(cartItem.id);
              },
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.red,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
