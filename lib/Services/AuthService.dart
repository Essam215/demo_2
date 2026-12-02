import 'package:demo_2/Models/AuthModel.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegistrationServices {
  static Dio dio = Dio();
  static const String baseUrl = "https://e-shoppingapi.runasp.net/api";

  static Future<RegistrationModel> loginData({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "$baseUrl/auth/login",
        data: {"email": email, "password": password},
      );

      RegistrationModel model = RegistrationModel.fromJSon(response.data);

      SharedPreferences prefs = await SharedPreferences.getInstance();

      await prefs.setString("token", model.data!["token"]);

      return model;
    } on DioException catch (dioError) {
      throw Exception("Dio Error: ${dioError.message}");
    } catch (error) {
      throw Exception("Other error: ${error.toString()}");
    }
  }

  static Future<RegistrationModel> signUpData({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "$baseUrl/auth/register",
        data: {
          "name": name,
          "phone": phone,
          "email": email,
          "password": password,
        },
      );

      return RegistrationModel.fromJSon(response.data);
    } on DioException catch (dioError) {
      throw Exception("Dio Error: ${dioError.message}");
    } catch (error) {
      throw Exception("Other error: ${error.toString()}");
    }
  }
}
