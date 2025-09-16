import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wethar/Custom_Widgets/Textfiled_Custom.dart';
import 'package:wethar/Custom_Widgets/Weather_modle_custom.dart';
import 'package:wethar/Provider/providers.dart';
import 'package:wethar/services/modles.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime? selectedDate;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    var weatherProvider = Provider.of<WeatherProvider>(context, listen: false);
    if (selectedDate == null &&
        weatherProvider.dailyWeather != null &&
        weatherProvider.dailyWeather!.isNotEmpty) {
      setState(() {
        selectedDate = weatherProvider.dailyWeather![0].time;
      });
      weatherProvider.fetchHourlyWeather(
          cityName: weatherProvider.dailyWeather![0].city, date: selectedDate!);
    }
  }

  @override
  Widget build(BuildContext context) {
    var weatherProvider = Provider.of<WeatherProvider>(context);
    List<weathermodle>? dailyWeather = weatherProvider.dailyWeather;
    List<weathermodle>? hourlyWeather = weatherProvider.hourlyWeather;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/summer.jpg'),
            fit: BoxFit
                .cover, // Adjusts the image to cover the entire background
            opacity:
                0.9, // Optional: Adds transparency to make content more readable
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              TextfiledCustom(onSearch: (cityName) async {
                await weatherProvider.fetchDailyWeather(cityName: cityName);
                if (weatherProvider.dailyWeather != null &&
                    weatherProvider.dailyWeather!.isNotEmpty) {
                  setState(() {
                    selectedDate = weatherProvider.dailyWeather![0].time;
                  });
                  await weatherProvider.fetchHourlyWeather(
                      cityName: cityName, date: selectedDate!);
                }
              }),
              const SizedBox(height: 20),
              if (dailyWeather != null && dailyWeather.isNotEmpty) ...[
                GestureDetector(
                  onTap: () async {
                    setState(() {
                      selectedDate = dailyWeather[0].time;
                    });
                    await weatherProvider.fetchHourlyWeather(
                        cityName: dailyWeather[0].city, date: selectedDate!);
                  },
                  child: WeatherModleCustom(weather: dailyWeather[0]),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: dailyWeather.sublist(1).map((weather) {
                    return Expanded(
                      child: GestureDetector(
                        onTap: () async {
                          setState(() {
                            selectedDate = weather.time;
                          });
                          await weatherProvider.fetchHourlyWeather(
                              cityName: dailyWeather[0].city,
                              date: selectedDate!);
                        },
                        child: Card(
                          color: Colors.blue,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                Image.asset(
                                    weather.setimage() ??
                                        'lib/assets/images/clear.png',
                                    width: 40,
                                    height: 40),
                                Text("${weather.temp.round()}°C",
                                    style: const TextStyle(
                                        fontSize: 16, color: Colors.white)),
                                Text("${weather.maxtemp.round()}°C",
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.white70)),
                                Text("${weather.mintemp.round()}°C",
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.white70)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                if (selectedDate != null &&
                    hourlyWeather != null &&
                    hourlyWeather.isNotEmpty) ...[
                  SizedBox(
                    height: 300,
                    child: ListView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: hourlyWeather.length,
                      itemBuilder: (context, index) {
                        var weather = hourlyWeather[index];
                        return Card(
                          color: weather.setcolor(),
                          margin: const EdgeInsets.symmetric(
                              vertical: 8.0, horizontal: 4.0),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("${weather.time.hour}:00",
                                    style: const TextStyle(
                                        fontSize: 16, color: Colors.white)),
                                Image.asset(
                                    weather.setimage() ??
                                        'lib/assets/images/clear.png',
                                    width: 30,
                                    height: 30),
                                Text("${weather.temp.round()}°C",
                                    style: const TextStyle(
                                        fontSize: 16, color: Colors.white)),
                                Text(weather.weathestatename,
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.white70)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
