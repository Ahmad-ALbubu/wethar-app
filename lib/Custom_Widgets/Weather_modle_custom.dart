import 'package:flutter/material.dart';
import 'package:wethar/services/modles.dart';

class WeatherModleCustom extends StatelessWidget {
  final weathermodle weather;

  WeatherModleCustom({required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(weather.city,
                    style: const TextStyle(fontSize: 20, color: Colors.white)),
                Text("${weather.time.day}/${weather.time.month}",
                    style:
                        const TextStyle(fontSize: 16, color: Colors.white70)),
                Text(weather.weathestatename,
                    style:
                        const TextStyle(fontSize: 16, color: Colors.white70)),
              ],
            ),
            Row(
              children: [
                Image.asset(weather.setimage() ?? 'assets/images/clear.png',
                    width: 50, height: 50),
                const SizedBox(width: 16),
                Column(
                  children: [
                    Text("${weather.temp.round()}°C",
                        style:
                            const TextStyle(fontSize: 20, color: Colors.white)),
                    Text("Max: ${weather.maxtemp.round()}°C",
                        style: const TextStyle(
                            fontSize: 16, color: Colors.white70)),
                    Text("Min: ${weather.mintemp.round()}°C",
                        style: const TextStyle(
                            fontSize: 16, color: Colors.white70)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
