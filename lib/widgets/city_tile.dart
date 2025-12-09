import 'package:flutter/material.dart';

class CityTile extends StatelessWidget {
  final String cityName;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const CityTile({
    super.key,
    required this.cityName,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: const Icon(Icons.location_city, size: 40, color: Colors.orange),
        title: Text(
          cityName,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red, size: 30),
          onPressed: onDelete,
        ),
        onTap: onTap,
      ),
    );
  }
}