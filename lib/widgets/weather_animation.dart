import 'package:flutter/material.dart';

class WeatherAnimation extends StatelessWidget {
  final String condition;
  const WeatherAnimation({super.key, required this.condition});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: condition.toLowerCase().contains('rain')
              ? [const Color(0xFF2C3E50), const Color(0xFF34495E), const Color(0xFF2C3E50)]
              : condition.toLowerCase().contains('cloud')
                  ? [Colors.grey[800]!, Colors.grey[700]!, Colors.grey[600]!]
                  : [Colors.blue[400]!, Colors.blue[600]!, Colors.blue[900]!],
        ),
      ),
      child: Stack(
        children: [
          if (condition.toLowerCase().contains('rain'))
            ...List.generate(40, (i) => RainDrop(key: ValueKey(i), delay: i * 0.1)),
          if (condition.toLowerCase().contains('clear') || condition.toLowerCase().contains('sun'))
            const Align(alignment: Alignment.topRight, child: Icon(Icons.wb_sunny, size: 120, color: Colors.yellow)),
          if (condition.toLowerCase().contains('cloud'))
            const Center(child: Icon(Icons.cloud, size: 180, color: Colors.white70)),
        ],
      ),
    );
  }
}

class RainDrop extends StatefulWidget {
  final double delay;
  const RainDrop({required this.delay, super.key});

  @override
  State<RainDrop> createState() => _RainDropState();
}

class _RainDropState extends State<RainDrop> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          top: _controller.value * MediaQuery.of(context).size.height,
          left: (DateTime.now().millisecondsSinceEpoch + (widget.delay * 1000)) % MediaQuery.of(context).size.width,
          child: const Icon(Icons.water_drop, color: Colors.white60, size: 20),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}