import 'package:demo_2/Models/CartModel.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartServices {
  static Dio dio = Dio();
  static const String baseUrl = "https://e-shoppingapi.runasp.net/api";

  // Get Cart
  static Future<CartModel> getCart() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");

      Response response = await dio.get(
        "$baseUrl/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      return CartModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception("Dio Error: ${dioError.message}");
    } catch (error) {
      throw Exception("Other error: ${error.toString()}");
    }
  }

  // Add to Cart
  static Future<void> addToCart({
    required int productId,
    required int quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");

      await dio.post(
        "$baseUrl/Cart",
        data: {"productId": productId, "quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception("Dio Error: ${dioError.message}");
    } catch (error) {
      throw Exception("Other error: ${error.toString()}");
    }
  }

  // Update Quantity
  static Future<void> updateCart({
    required int cartItemId,
    required int quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");

      await dio.put(
        "$baseUrl/Cart/$cartItemId",
        data: {"quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception("Dio Error: ${dioError.message}");
    } catch (error) {
      throw Exception("Other error: ${error.toString()}");
    }
  }

  // Delete Item
  static Future<void> deleteCart(int cartItemId) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");

      await dio.delete(
        "$baseUrl/Cart/$cartItemId",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception("Dio Error: ${dioError.message}");
    } catch (error) {
      throw Exception("Other error: ${error.toString()}");
    }
  }
}
