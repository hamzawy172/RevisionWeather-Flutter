import 'package:flutter/material.dart';
import 'package:reviosion_1/Models/Weather_Model.dart';
import 'package:reviosion_1/Services/Weather_Service.dart';

class WeatherProvider extends ChangeNotifier {
  WeatherModel? weatherModel;

  Future<void> getcountryprovider() async {
    weatherModel = await WeatherService.getcountry();
    notifyListeners();
  }
}
