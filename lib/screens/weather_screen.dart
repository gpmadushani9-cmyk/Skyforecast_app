
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skyforecast_app/providers/app_providers.dart';

class WeatherScreen extends ConsumerStatefulWidget {
  const WeatherScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends ConsumerState<WeatherScreen> {
  late String cityName = "Loading...";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      cityName = args?['cityName']?.toString().trim() ?? "Current Location";
      if (cityName.isEmpty) cityName = "Current Location";
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final favorites = ref.watch(favoritesProvider as ProviderListenable<dynamic>);
    final isFavorite = favorites.contains(cityName);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          cityName,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
   
          IconButton(
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                key: ValueKey(isFavorite),
                color: isFavorite ? Colors.red : Colors.white,
                size: 34,
              ),
            ),
            onPressed: () {
              ref.read(favoritesProvider.notifier).toggle(cityName);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isFavorite
                        ? '$cityName removed from favorites'
                        : '$cityName added to favorites!',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  backgroundColor: isFavorite ? Colors.redAccent : Colors.green,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
          const SizedBox(width: 12),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E3C72), Color(0xFF2A5298)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 30),

            Card(
              elevation: 12,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
              color: Colors.white.withOpacity(0.25),
              child: Padding(
                padding: const EdgeInsets.all(35),
                child: Column(
                  children: [
                    Text(
                      cityName,
                      style: const TextStyle(fontSize: 38, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 25),
                    Image.network("https://openweathermap.org/img/wn/02d.png", width: 200),
                    const SizedBox(height: 10),
                    const Text("29°C", style: TextStyle(fontSize: 94, color: Colors.white, fontWeight: FontWeight.w300)),
                    const Text("Partly Cloudy", style: TextStyle(fontSize: 28, color: Colors.white70)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 50),

            const Text(
              "7-Day Forecast",
              style: TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),

        
            ...[
              {"day": "Today", "temp": "29", "icon": "02d"},
              {"day": "Tue",   "temp": "30", "icon": "01d"},
              {"day": "Wed",   "temp": "28", "icon": "10d"},
              {"day": "Thu",   "temp": "27", "icon": "09d"},
              {"day": "Fri",   "temp": "30", "icon": "04d"},
              {"day": "Sat",   "temp": "31", "icon": "01d"},
              {"day": "Sun",   "temp": "29", "icon": "03d"},
            ].map((day) => Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              color: Colors.white.withOpacity(0.18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: ListTile(
                leading: Image.network(
                  "https://openweathermap.org/img/wn/${day['icon']}.png", // Correct URL
                  width: 65,
                ),
                title: Text(
                  day['day'] as String,
                  style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
                ),
                trailing: Text(
                  "${day['temp']}°C",
                  style: const TextStyle(fontSize: 26, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            )),

            const SizedBox(height: 60),

            // Back Button
            Center(
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.home, size: 28),
                label: const Text("Back to Home", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blue.shade800,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}