class CartItemModel {
  final int id;
  final int productId;
  final String name;
  final num price;
  final String image;
  final int quantity;

  CartItemModel({
    required this.id,
    required this.productId,
    required this.name,
    required this.price,
    required this.image,
    required this.quantity,
  });
}

class CartModel {
  final List<CartItemModel> cartItems;

  CartModel({required this.cartItems});

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final tempList = json['data']
        .map<CartItemModel>(
          (cartItem) => CartItemModel(
            id: cartItem['id'],
            productId: cartItem['productId'],
            name: cartItem['productName'],
            price: cartItem['price'],
            image: cartItem['image'],
            quantity: cartItem['quantity'],
          ),
        )
        .toList();

    return CartModel(cartItems: tempList);
  }
}
