import 'package:demo_2/Models/ProductsModel.dart';
import 'package:dio/dio.dart';

class ProductServices {
  static Dio dio = Dio();
  static const String baseUrl = "https://e-shoppingapi.runasp.net/api";

  static Future<ProductsModel> getProducts() async {
    try {
      Response response = await dio.get("$baseUrl/products");

      return ProductsModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception("Dio Error: ${dioError.message}");
    } catch (error) {
      throw Exception("Other error: ${error.toString()}");
    }
  }
}
