
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skyforecast_app/providers/app_providers.dart';


class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  String _getProvince(String city) {
    const Map<String, String> cityToProvince = {
      'Colombo': 'Western',
      'Gampaha': 'Western',
      'Kalutara': 'Western',
      'Kandy': 'Central',
      'Matale': 'Central',
      'Nuwara Eliya': 'Central',
      'Galle': 'Southern',
      'Matara': 'Southern',
      'Hambantota': 'Southern',
      'Jaffna': 'Northern',
      'Kilinochchi': 'Northern',
      'Mannar': 'Northern',
      'Vavuniya': 'Northern',
      'Mullaitivu': 'Northern',
      'Batticaloa': 'Eastern',
      'Ampara': 'Eastern',
      'Trincomalee': 'Eastern',
      'Kurunegala': 'North Western',
      'Puttalam': 'North Western',
      'Anuradhapura': 'North Central',
      'Polonnaruwa': 'North Central',
      'Badulla': 'Uva',
      'Monaragala': 'Uva',
      'Ratnapura': 'Sabaragamuwa',
      'Kegalle': 'Sabaragamuwa',
    };
    return cityToProvince[city.trim()] ?? 'Other';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedRegion = ref.watch(regionProvider);       
    final allFavorites = ref.watch(favoritesProvider);        

    
    final displayedCities = selectedRegion == 'All'
        ? allFavorites
        : allFavorites.where((city) => _getProvince(city) == selectedRegion).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedRegion == 'All'
              ? "My Favorites (${allFavorites.length})"
              : "$selectedRegion (${displayedCities.length})",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: Colors.deepPurple.shade700,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E1E2E), Color(0xFF16213E)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: displayedCities.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite_border, size: 120, color: Colors.grey[600]),
                    const SizedBox(height: 24),
                    Text(
                      selectedRegion == 'All'
                          ? "No favorite cities yet!\nTap the heart to save"
                          : "No favorites in $selectedRegion",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 22, color: Colors.grey[400]),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: displayedCities.length,
                itemBuilder: (context, index) {
                  final city = displayedCities[index];

                  return Dismissible(
                    key: Key(city),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      decoration: BoxDecoration(
                        color: Colors.red.shade600,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 30),
                      child: const Icon(Icons.delete_forever, color: Colors.white, size: 40),
                    ),
                    onDismissed: (_) {
                      ref.read(favoritesProvider.notifier).toggle(city);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("$city removed from favorites"),
                          backgroundColor: Colors.red,
                          behavior: SnackBarBehavior.floating,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 10,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      color: Colors.white.withOpacity(0.18),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.redAccent,
                          child: Text(
                            city[0],
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ),
                        title: Text(
                          city,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        subtitle: Text(
                          _getProvince(city),
                          style: const TextStyle(color: Colors.white70, fontSize: 15),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white70),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pushNamed(context, '/weather', arguments: {'cityName': city});
                        },
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}