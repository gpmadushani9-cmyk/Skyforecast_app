import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings & °C/°F Toggle"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          "Temperature Unit Toggle\n& More Settings\nComing Soon!",
          style: TextStyle(fontSize: 28, color: Colors.white70),
          textAlign: TextAlign.center,
        ),
      ),
      backgroundColor: const Color(0xFF1E3C72),
    );
  }
}