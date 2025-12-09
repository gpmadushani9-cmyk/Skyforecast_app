// lib/services/location_service.dart
import 'package:geolocator/geolocator.dart';

class LocationService {
  // Current location එක ගන්න method එක
  Future<Position> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Location service on ද?
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied.');
    }

    // Location එක ගන්නවා
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}