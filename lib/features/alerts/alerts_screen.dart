
import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  final List<Map<String, dynamic>> alerts = const [
    {
      "city": "Colombo",
      "title": "Heavy Rain Alert",
      "desc": "Heavy rainfall expected tonight. Possible flooding in low-lying areas.",
      "color": Colors.red,
      "icon": Icons.warning_amber,
    },
    {
      "city": "Kandy",
      "title": "Strong Winds",
      "desc": "Winds up to 60 km/h expected tomorrow morning.",
      "color": Colors.orange,
      "icon": Icons.air,
    },
    {
      "city": "Galle",
      "title": "Thunderstorm Warning",
      "desc": "Thunderstorms with lightning likely in the evening.",
      "color": Colors.purple,
      "icon": Icons.bolt,
    },
    {
      "city": "Jaffna",
      "title": "High Temperature",
      "desc": "Temperature may reach 36°C. Stay hydrated!",
      "color": Colors.deepOrange,
      "icon": Icons.thermostat,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather Alerts"),
        backgroundColor: Colors.red[700],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: alerts.isEmpty
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.notifications_off, size: 80, color: Colors.white54),
                    SizedBox(height: 20),
                    Text("No active alerts", style: TextStyle(fontSize: 24, color: Colors.white70)),
                    Text("You're all clear!", style: TextStyle(color: Colors.white54)),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: alerts.length,
                itemBuilder: (context, index) {
                  final alert = alerts[index];
                  return Card(
                    color: alert["color"] as Color,
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 8,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(20),
                      leading: CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.2),
                        child: Icon(
                          alert["icon"] as IconData,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      title: Text(
                        alert["title"] as String,
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              alert["city"] as String,
                              style: const TextStyle(color: Colors.white70, fontSize: 16),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              alert["desc"] as String,
                              style: const TextStyle(color: Colors.white, fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 20),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Alert: ${alert["title"]} in ${alert["city"]}"),
                            backgroundColor: alert["color"] as Color,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}