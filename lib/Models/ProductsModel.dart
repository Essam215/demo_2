class ProductModel {
  final int id;
  final String name;
  final num price;
  final String image;
  final String description;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
  });
}

class ProductsModel {
  final List<ProductModel> products;

  ProductsModel({required this.products});

  factory ProductsModel.fromJson(Map<String, dynamic> json) {
    final tempList = json['data']
        .map<ProductModel>(
          (product) => ProductModel(
            id: product['id'],
            name: product['name'],
            price: product['price'],
            image: product['image'],
            description: product['description'],
          ),
        )
        .toList();

    return ProductsModel(products: tempList);
  }
}
