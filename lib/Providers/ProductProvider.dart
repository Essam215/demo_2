import 'package:demo_2/Models/ProductsModel.dart';
import 'package:demo_2/Services/ProductService.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier {
  ProductsModel? productModel;

  Future<void> getProductsProvider() async {
    productModel = await ProductServices.getProducts();

    notifyListeners();
  }
}
