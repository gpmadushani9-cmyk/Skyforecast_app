import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final temperatureProvider = StateNotifierProvider<TemperatureNotifier, bool>((ref) => TemperatureNotifier());

class TemperatureNotifier extends StateNotifier<bool> {
  TemperatureNotifier() : super(true) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool('isCelsius') ?? true;
  }

  void toggle() async {
    state = !state;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isCelsius', state);
  }
}

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<String>>((ref) => FavoritesNotifier());

class FavoritesNotifier extends StateNotifier<List<String>> {
  FavoritesNotifier() : super([]) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getStringList('favorites') ?? [];
  }

  void toggle(String city) async {
    final updated = state.contains(city)
        ? state.where((c) => c != city).toList()
        : [...state, city];

    state = updated;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', updated);
  }

  bool isFavorite(String city) => state.contains(city);
}


final regionProvider = StateNotifierProvider<RegionNotifier, String>((ref) => RegionNotifier());

class RegionNotifier extends StateNotifier<String> {
  RegionNotifier() : super('All') {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getString('selected_region') ?? 'All';
  }

  void setRegion(String region) async {
    state = region;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_region', region);
  }
}