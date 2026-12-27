import 'package:dio/dio.dart';
import 'package:reviosion_1/Models/AuthModel.dart';

class AuthService {
  static Dio dio = Dio();

  static Future<Authmodel> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://elsewedyteam.runasp.net/api/Register/AddUser",
        data: {
          "name": name,
          "email": email,
          "password": password,
          "phone": phone,
        },
      );
      return Authmodel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<Authmodel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://elsewedyteam.runasp.net/api/Login/CheckUser",
        data: {"email": email, "password": password},
      );
      return Authmodel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
