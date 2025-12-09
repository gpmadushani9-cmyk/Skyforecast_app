import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:skyforecast_app/models/weather_model.dart';


class WeatherService {
  final String apiKey = '2ab6a9fd4ba2a3cabe938f3a4124299f';

  // Search by city name
  Future<WeatherModel> getWeather(String cityName) async {
    final url = 'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('City not found');
    }
  }

  // Current location weather - මේ method එක එකතු කළා!
  Future<WeatherModel> getWeatherByLocation(double lat, double lon) async {
    final url = 'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$apiKey&units=metric';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather');
    }
  }
}