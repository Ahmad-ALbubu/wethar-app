import 'package:flutter/material.dart';
import 'package:wethar/services/modles.dart';
import 'package:wethar/services/weather_services.dart';

class WeatherProvider with ChangeNotifier {
  List<weathermodle>? _dailyWeather;
  List<weathermodle>? _hourlyWeather;

  List<weathermodle>? get dailyWeather => _dailyWeather;
  List<weathermodle>? get hourlyWeather => _hourlyWeather;

  final WeatherServices _weatherServices = WeatherServices();

  Future<void> fetchDailyWeather({required String cityName}) async {
    _dailyWeather = await _weatherServices.getDailyWeather(cityName: cityName);
    _hourlyWeather = null; // إعادة تعيين البيانات الساعية عند البحث
    notifyListeners();
  }

  Future<void> fetchHourlyWeather(
      {required String cityName, required DateTime date}) async {
    _hourlyWeather =
        await _weatherServices.getHourlyWeather(cityName: cityName, date: date);
    notifyListeners();
  }
}
