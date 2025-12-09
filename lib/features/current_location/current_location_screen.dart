import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:skyforecast_app/services/location_service.dart';
import 'package:skyforecast_app/services/weather_service.dart';

class CurrentLocationScreen extends StatefulWidget {
  const CurrentLocationScreen({super.key});

  @override
  State<CurrentLocationScreen> createState() => _CurrentLocationScreenState();
}

class _CurrentLocationScreenState extends State<CurrentLocationScreen> {
  String locationMessage = "Getting your location...";
  String weatherInfo = "";
  String extraInfo = "";
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _getCurrentLocationWeather();
  }

  Future<void> _getCurrentLocationWeather() async {
    try {
      final locationService = LocationService();
      Position position = await locationService.determinePosition();

      final weatherService = WeatherService();
      final weatherData = await weatherService.getWeatherByLocation(
        position.latitude,
        position.longitude,
      );

      setState(() {
        locationMessage = "You are in ${weatherData.cityName}";
        weatherInfo = "${weatherData.temp.toStringAsFixed(1)}°C\n"
            "${weatherData.mainCondition}\n"
            "${weatherData.description}";
        extraInfo = "Humidity: ${weatherData.humidity}%\n"
            "Wind: ${weatherData.windSpeed} m/s\n"
            "Pressure: ${weatherData.pressure} hPa";
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        locationMessage = "Error: $e";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Current Location Weather"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1E3C72), Color(0xFF2A5298)],
          ),
        ),
        child: Center(
          child: isLoading
              ? const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.white),
                    SizedBox(height: 20),
                    Text(
                      "Fetching your location...",
                      style: TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.location_on, size: 100, color: Colors.white),
                    const SizedBox(height: 30),
                    Text(
                      locationMessage,
                      style: const TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      weatherInfo,
                      style: const TextStyle(
                        fontSize: 36,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        extraInfo,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white70,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}