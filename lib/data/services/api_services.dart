import 'package:dio/dio.dart';
import 'package:weather_app/data/models/weather_model.dart';

class ApiServices{
  final Dio dio;
  final String apiKey = "af8fc7640f9c4316b2e155321252412";
  final String baseUrl = "http://api.weatherapi.com/v1";

  ApiServices(this.dio);

  Future<WeatherModel> getWeatherData({required String cityName})async
  {
    try {
      final response = await dio.get("$baseUrl/forecast.json",queryParameters: {
        'key':apiKey,
        'q':cityName,
        'day':1
      });
      if(response.statusCode == 200)
        {
          WeatherModel wModel = WeatherModel.fromJson(response.data);
          return wModel;
        }
      else
        {
          throw Exception(response.data["error"]["message"]);
        }
    } on DioException catch (e) {
      if(e.response?.statusCode == 400)
        {
          throw Exception(e.response?.data["error"]["message"]);
        }
      else
        {
          throw Exception("Failed to fetch data");
        }
    }
  }
}