
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class ForecastByDatePicker extends StatefulWidget {
  const ForecastByDatePicker({Key? key}) : super(key: key);

  @override
  State<ForecastByDatePicker> createState() => _ForecastByDatePickerState();
}

class _ForecastByDatePickerState extends State<ForecastByDatePicker> {
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();

  final Map<String, Map<String, dynamic>> mockData = {
    "2025-12-09": {"temp": 31.5, "desc": "Mostly Sunny", "icon": Icons.wb_sunny},
    "2025-12-10": {"temp": 29.0, "desc": "Light Rain", "icon": Icons.umbrella},
    "2025-12-11": {"temp": 32.0, "desc": "Clear Sky", "icon": Icons.brightness_5},
    "2025-12-12": {"temp": 27.0, "desc": "Thunderstorm", "icon": Icons.thunderstorm},
    "2025-12-13": {"temp": 30.5, "desc": "Partly Cloudy", "icon": Icons.cloud},
  };

  Map<String, dynamic>? getForecast() {
    final key = DateFormat('yyyy-MM-dd').format(_selectedDay);
    return mockData[key];
  }

  @override
  Widget build(BuildContext context) {
    final data = getForecast();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 50, 20, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("7-Day Forecast", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 32),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),

        Card(
          margin: const EdgeInsets.all(20),
          child: TableCalendar(
            firstDay: DateTime.now(),
            lastDay: DateTime.now().add(const Duration(days: 16)),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
            onDaySelected: (selected, focused) {
              setState(() {
                _selectedDay = selected;
                _focusedDay = focused;
              });
            },
            calendarStyle: const CalendarStyle(
              selectedDecoration: BoxDecoration(color: Colors.purple, shape: BoxShape.circle),
              todayDecoration: BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
            ),
          ),
        ),

        if (data != null)
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(data['icon'], size: 100, color: Colors.white),
                  const SizedBox(height: 20),
                  Text("${data['temp']}°C", style: const TextStyle(fontSize: 64, color: Colors.white)),
                  Text(data['desc'], style: const TextStyle(fontSize: 24, color: Colors.white70)),
                ],
              ),
            ),
          )
        else
          const Expanded(
            child: Center(
              child: Text("No forecast for this date", style: TextStyle(color: Colors.white70, fontSize: 18)),
            ),
          ),
      ],
    );
  }
}