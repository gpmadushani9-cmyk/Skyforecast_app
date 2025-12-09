import 'package:flutter/material.dart';
import 'package:skyforecast_app/models/weather_model.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;
  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(20),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(weather.cityName, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            Text("${weather.temp.toStringAsFixed(1)}°C", style: const TextStyle(fontSize: 48)),
            Text(weather.description.toUpperCase(), style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(children: [const Icon(Icons.water_drop), Text("${weather.humidity}%")]),
                Column(children: [const Icon(Icons.air), Text("${weather.windSpeed} m/s")]),
                Column(children: [const Icon(Icons.compress), Text("${weather.pressure} hPa")]),
              ],
            ),
          ],
        ),
      ),
    );
  }
}