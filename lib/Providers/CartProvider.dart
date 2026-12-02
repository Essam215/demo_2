import 'package:demo_2/Models/CartModel.dart';
import 'package:demo_2/Services/CartService.dart';
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartModel;

  Future<void> getCartProvider() async {
    cartModel = await CartServices.getCart();

    notifyListeners();
  }

  Future<void> addToCartProvider({
    required int productId,
    required int quantity,
  }) async {
    await CartServices.addToCart(productId: productId, quantity: quantity);

    await getCartProvider();
  }

  Future<void> updateCartProvider({
    required int cartItemId,
    required int quantity,
  }) async {
    await CartServices.updateCart(cartItemId: cartItemId, quantity: quantity);

    await getCartProvider();
  }

  Future<void> deleteCartProvider(int cartItemId) async {
    await CartServices.deleteCart(cartItemId);

    await getCartProvider();
  }
}
