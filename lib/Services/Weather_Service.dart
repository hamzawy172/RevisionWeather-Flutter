import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:reviosion_1/Models/Weather_Model.dart';

class WeatherService {
  static Dio dio = Dio();

  static Future<WeatherModel> getcountry() async {
    try {
      Response response = await dio.get(
        "https://iats.runasp.net/api/Country/GetCountries",
      );
      return WeatherModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
