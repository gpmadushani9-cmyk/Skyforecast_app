// lib/features/home/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:skyforecast_app/features/alerts/alerts_screen.dart';
import 'package:skyforecast_app/features/favorites/favorites_screen.dart';
import 'package:skyforecast_app/providers/app_providers.dart';
import 'package:skyforecast_app/widgets/forecast_by_date_picker.dart';
import 'package:skyforecast_app/widgets/region_dialog.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  // Current Location – async gaps fix කරලා
  Future<void> _getCurrentLocation(BuildContext context, WidgetRef ref) async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enable GPS'), backgroundColor: Colors.red),
      );
      return;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location permission denied'), backgroundColor: Colors.red),
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Location permission permanently denied'), backgroundColor: Colors.red),
      );
      return;
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        // desiredAccuracy deprecated → Flutter 3.24+ වලට settings use කරනවා
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10,
        ),
      );

      if (!context.mounted) return;
      Navigator.pushNamed(context, '/weather', arguments: {
        'lat': position.latitude,
        'lon': position.longitude,
        'cityName': 'Current Location',
      });
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to get location'), backgroundColor: Colors.orange),
      );
    }
  }

  // Search City + Auto Save
  Future<void> _searchCity(BuildContext context, WidgetRef ref) async {
    final result = await showDialog<String>(
      context: context,
      builder: (_) {
        final controller = TextEditingController();
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Search City', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: TextField(
            controller: controller,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'e.g. Colombo, Kandy, Galle',
              hintStyle: const TextStyle(color: Colors.white54),
              filled: true,
              fillColor: Colors.grey[800],
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.white30),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(_, null), child: const Text('Cancel', style: TextStyle(color: Colors.white70))),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () => Navigator.pop(_, controller.text.trim()),
              child: const Text('Go'),
            ),
          ],
        );
      },
    );

    if (result == null || result.isEmpty) return;
    if (!context.mounted) return;

    Navigator.pushNamed(context, '/weather', arguments: {'cityName': result});
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(regionProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 40, bottom: 20),
                child: Text(
                  'SkyForecast',
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
              const SizedBox(height: 40),

              Expanded(
                child: GridView.count(
                  padding: const EdgeInsets.all(20),
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 1.1,
                  children: [
                    _featureCard(
                      context,
                      color: Colors.blue,
                      icon: Icons.my_location,
                      title: 'Current\nLocation',
                      onTap: () => _getCurrentLocation(context, ref),
                    ),
                    _featureCard(
                      context,
                      color: Colors.green,
                      icon: Icons.search,
                      title: 'Search\nCity',
                      onTap: () => _searchCity(context, ref),
                    ),
                    _featureCard(
                      context,
                      color: Colors.purple,
                      icon: Icons.calendar_today,
                      title: '7-Day\nForecast',
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (_) => Container(
                            height: MediaQuery.of(context).size.height * 0.9,
                            decoration: const BoxDecoration(
                              color: Color(0xFF0D47A1),
                              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                            ),
                            child: const ForecastByDatePicker(),
                          ),
                        );
                      },
                    ),
                    _featureCard(
                      context,
                      color: Colors.orange,
                      icon: Icons.star,
                      title: 'Favorites',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FavoritesScreen())),
                    ),
                    _featureCard(
                      context,
                      color: Colors.red,
                      icon: Icons.notifications_active,
                      title: 'Weather\nAlerts',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AlertsScreen())),
                    ),
                    _featureCard(
                      context,
                      color: Colors.teal,
                      icon: Icons.thermostat,
                      title: '°C / °F\nToggle',
                      onTap: () {
                        ref.read(temperatureProvider.notifier).toggle();
                        final isCelsius = ref.read(temperatureProvider);

                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Temperature: ${isCelsius ? '°C' : '°F'}"),
                            backgroundColor: isCelsius ? Colors.blue[800] : Colors.orange[800],
                            behavior: SnackBarBehavior.floating,
                            margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height - 200, left: 60, right: 60),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                    Consumer(builder: (context, ref, child) {
                      final region = ref.watch(regionProvider);
                      return _featureCard(
                        context,
                        color: Colors.indigo,
                        icon: Icons.filter_list,
                        title: 'Region Filter\n$region',
                        onTap: () async {
                          final selected = await showDialog<String>(context: context, builder: (_) => const RegionDialog());
                          if (selected == null || selected == region) return;
                          if (!context.mounted) return;

                          ref.read(regionProvider.notifier).setRegion(selected);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Region: $selected"),
                              backgroundColor: Colors.indigo[700],
                              behavior: SnackBarBehavior.floating,
                              margin: const EdgeInsets.only(bottom: 100, left: 50, right: 50),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _featureCard(
    BuildContext context, {
    required Color color,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(77), blurRadius: 10, offset: const Offset(0, 5)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.white),
            const SizedBox(height: 15),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}