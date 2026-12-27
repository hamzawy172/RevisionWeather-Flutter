import 'package:flutter/material.dart';
import 'package:reviosion_1/Models/AuthModel.dart';
import 'package:reviosion_1/Services/Auth_Service.dart';

class AuthProvider extends ChangeNotifier {
  Authmodel? rigsterModel;
  Authmodel? loginModel;

  Future<void> rigsterprovider({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    rigsterModel = await AuthService.register(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
    notifyListeners();
  }

  Future<void> loginprovider({
    required String email,
    required String password,
  }) async {
    loginModel = await AuthService.login(email: email, password: password);
    notifyListeners();
  }
}
