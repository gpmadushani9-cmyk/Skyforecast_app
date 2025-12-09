import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skyforecast_app/models/weather_model.dart'; // ← මේක එකතු කළා!

class SearchWeatherScreen extends StatefulWidget {
  final String? cityName;
  const SearchWeatherScreen({super.key, this.cityName});

  @override
  State<SearchWeatherScreen> createState() => _SearchWeatherScreenState();
}

class _SearchWeatherScreenState extends State<SearchWeatherScreen> {
  final TextEditingController _controller = TextEditingController();
  WeatherModel? weather;
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    if (widget.cityName != null) {
      _controller.text = widget.cityName!;
      fetchWeather(widget.cityName!);
    }
  }

  Future<void> checkFavorite() async {
    final prefs = await SharedPreferences.getInstance();
    final favs = prefs.getStringList('favorite_cities') ?? [];
    setState(() {
      isFavorite = favs.contains(weather?.cityName);
    });
  }

  Future<void> toggleFavorite() async {
    final prefs = await SharedPreferences.getInstance();
    final favs = prefs.getStringList('favorite_cities') ?? [];
    if (isFavorite) {
      favs.remove(weather?.cityName);
    } else {
      favs.add(weather!.cityName);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("${weather!.cityName} added to favorites ⭐")),
      );
    }
    await prefs.setStringList('favorite_cities', favs);
    setState(() => isFavorite = !isFavorite);
  }

  Future<void> fetchWeather(String inputCity) async {
    const apiKey = '2ab6a9fd4ba2a3cabe938f3a4124299f';
    final url = 'https://api.openweathermap.org/data/2.5/weather?q=$inputCity&appid=$apiKey&units=metric';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          weather = WeatherModel.fromJson(data); // ← WeatherModel use කළා!
        });
        await checkFavorite();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("City not found!")));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("No internet!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search Weather")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: "Enter City Name", border: OutlineInputBorder()),
              onSubmitted: (v) => fetchWeather(v),
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () => fetchWeather(_controller.text), child: const Text("Search")),
            const SizedBox(height: 30),
            if (weather != null)
              Card(
                elevation: 12,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(weather!.cityName, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                          IconButton(
                            icon: Icon(isFavorite ? Icons.star : Icons.star_border,
                                color: isFavorite ? Colors.orange : Colors.grey, size: 42),
                            onPressed: toggleFavorite,
                          ),
                        ],
                      ),
                      Text("${weather!.temp}°C", style: const TextStyle(fontSize: 56, color: Colors.orange)),
                      Text(weather!.description.toUpperCase(), style: const TextStyle(fontSize: 22)),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(children: [const Icon(Icons.water_drop), Text("${weather!.humidity}%")]),
                          Column(children: [const Icon(Icons.air), Text("${weather!.windSpeed} m/s")]),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}