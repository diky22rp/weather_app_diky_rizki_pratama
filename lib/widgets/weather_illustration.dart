import 'package:flutter/material.dart';

class WeatherIllustration extends StatelessWidget {
  const WeatherIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.wb_sunny, size: 130, color: Colors.yellow.shade600),
          Positioned(
            left: 40,
            child: Icon(Icons.cloud, size: 80, color: Colors.white),
          ),
          Positioned(
            right: 40,
            bottom: 20,
            child: Icon(Icons.cloud, size: 70, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
