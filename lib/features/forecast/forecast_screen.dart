import 'package:flutter/material.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("7-Day Forecast"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          "7-Day Forecast Feature\nComing Soon!",
          style: TextStyle(fontSize: 28, color: Colors.white70),
          textAlign: TextAlign.center,
        ),
      ),
      backgroundColor: const Color(0xFF1E3C72),
    );
  }
}