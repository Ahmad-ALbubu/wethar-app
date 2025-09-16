import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:wethar/services/modles.dart';

class WeatherServices {
  final String baseUrl = 'https://api.openweathermap.org/data/2.5/forecast';
  final String apiKey = '47798569986463735168f9b2e7470c1a';

  // جلب بيانات الطقس اليومية (5 أيام)
  Future<List<weathermodle>?> getDailyWeather(
      {required String cityName}) async {
    Uri url = Uri.parse('$baseUrl?q=$cityName&appid=$apiKey');
    http.Response response = await http.get(url);

    if (response.statusCode == 200) {
      dynamic data = jsonDecode(response.body);
      List<dynamic> forecastList = data['list'];

      // تجميع البيانات حسب اليوم
      Map<String, List<dynamic>> dailyForecasts = {};
      for (var item in forecastList) {
        DateTime date = DateTime.fromMillisecondsSinceEpoch(item['dt'] * 1000);
        String dayKey = '${date.year}-${date.month}-${date.day}';
        if (!dailyForecasts.containsKey(dayKey)) {
          dailyForecasts[dayKey] = [];
        }
        dailyForecasts[dayKey]!.add(item);
      }

      List<weathermodle> weatherList = [];
      dailyForecasts.forEach((key, items) {
        double avgTemp = items.fold(
                    0.0,
                    (sum, item) =>
                        sum + (item['main']['temp'] as num).toDouble()) /
                items.length -
            273.15;
        double maxTemp = items.fold(
                double.infinity * -1,
                (max, item) =>
                    (item['main']['temp_max'] as num).toDouble() > max
                        ? (item['main']['temp_max'] as num).toDouble()
                        : max) -
            273.15;
        double minTemp = items.fold(
                double.infinity,
                (min, item) =>
                    (item['main']['temp_min'] as num).toDouble() < min
                        ? (item['main']['temp_min'] as num).toDouble()
                        : min) -
            273.15;

        Map<String, int> weatherCount = {};
        for (var item in items) {
          String weatherState = item['weather'][0]['main'];
          weatherCount[weatherState] = (weatherCount[weatherState] ?? 0) + 1;
        }
        String dominantWeather = weatherCount.entries
            .reduce((a, b) => a.value > b.value ? a : b)
            .key;

        DateTime dayTime =
            DateTime.fromMillisecondsSinceEpoch(items[0]['dt'] * 1000);

        weatherList.add(weathermodle(
          city: data['city']['name'],
          temp: avgTemp,
          maxtemp: maxTemp,
          mintemp: minTemp,
          weathestatename: dominantWeather,
          time: dayTime,
        ));
      });

      return weatherList.take(5).toList();
    } else {
      return null;
    }
  }

  // جلب بيانات الطقس كل 3 ساعات ليوم معين
  Future<List<weathermodle>?> getHourlyWeather(
      {required String cityName, required DateTime date}) async {
    Uri url = Uri.parse('$baseUrl?q=$cityName&appid=$apiKey');
    http.Response response = await http.get(url);

    if (response.statusCode == 200) {
      dynamic data = jsonDecode(response.body);
      List<dynamic> forecastList = data['list'];

      String targetDay = '${date.year}-${date.month}-${date.day}';
      List<weathermodle> hourlyWeather = forecastList.where((item) {
        DateTime itemDate =
            DateTime.fromMillisecondsSinceEpoch(item['dt'] * 1000);
        return '${itemDate.year}-${itemDate.month}-${itemDate.day}' ==
            targetDay;
      }).map((item) {
        return weathermodle.fromJson(item, cityName: data['city']['name']);
      }).toList();

      return hourlyWeather;
    } else {
      return null;
    }
  }
}
