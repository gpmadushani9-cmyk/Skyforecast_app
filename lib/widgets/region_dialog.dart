
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_providers.dart'; // Correct import – keep කරන්න!

class RegionDialog extends ConsumerWidget {
  const RegionDialog({super.key});


  static const List<String> provinces = [
    'All',
    'Western',
    'Central',
    'Southern',
    'Northern',
    'Eastern',
    'North Western',
    'North Central',
    'Uva',
    'Sabaragamuwa',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRegion = ref.watch(regionProvider); // Correct way – no casting!

    return AlertDialog(
      backgroundColor: const Color(0xFF1A1A2E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text(
        'Select Region',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 22,
        ),
      ),
      content: SizedBox(
        width: double.maxFinite,
        height: 420,
        child: ListView.builder(
          itemCount: provinces.length,
          itemBuilder: (context, index) {
            final province = provinces[index];
            final isSelected = province == currentRegion;

            return ListTile(
              leading: Icon(
                isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                color: isSelected ? Colors.greenAccent : Colors.white70,
                size: 28,
              ),
              title: Text(
                province,
                style: TextStyle(
                  color: isSelected ? Colors.greenAccent : Colors.white,
                  fontSize: 18,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              onTap: () {
                // Correct way – no casting!
                ref.read(regionProvider.notifier).setRegion(province);
                Navigator.pop(context);
              },
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
        ),
      ],
    );
  }
}