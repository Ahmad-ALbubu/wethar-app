import 'package:flutter/material.dart';

class weathermodle {
  final String city;
  final double temp;
  final double maxtemp;
  final double mintemp;
  final DateTime time;
  final String weathestatename;

  weathermodle({
    required this.city,
    required this.temp,
    required this.maxtemp,
    required this.mintemp,
    required this.weathestatename,
    required this.time,
  });

  factory weathermodle.fromJson(dynamic data, {required String cityName}) {
    return weathermodle(
      city: cityName,
      temp: (data['main']['temp'] as num).toDouble() - 273.15,
      maxtemp: (data['main']['temp_max'] as num).toDouble() - 273.15,
      mintemp: (data['main']['temp_min'] as num).toDouble() - 273.15,
      time: DateTime.fromMillisecondsSinceEpoch(data['dt'] * 1000),
      weathestatename: data['weather'][0]['main'],
    );
  }

  String? setimage() {
    String trimmedWeatherStateName = weathestatename.trim();
    if (trimmedWeatherStateName == "Thunderstorm") {
      return "assets/images/thunderstorm.png";
    } else if (trimmedWeatherStateName == "Rain") {
      return "assets/images/rainy.png";
    } else if (trimmedWeatherStateName == "Snow") {
      return "assets/images/snow.png";
    } else if (trimmedWeatherStateName == "Clear") {
      return "assets/images/clear.png";
    } else if (trimmedWeatherStateName == "Clouds") {
      return "assets/images/cloudy.png";
    }
    return "assets/images/clear.png";
  }

  MaterialColor? setcolor() {
    if (temp <= 5) {
      return Colors.blue;
    } else if (temp > 5 && temp <= 20) {
      return Colors.blue;
    } else if (temp >= 21) {
      return Colors.blue;
    }
    return Colors.blue;
  }

  MaterialColor? appcolor() {
    return Colors.blue;
  }
}
