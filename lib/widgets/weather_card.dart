import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../utils/responsive.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    bool isSmall = Responsive.isSmallScreen(context);

    return Container(
      padding: EdgeInsets.all(isSmall ? 14 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(isSmall ? 20 : 26),
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: isSmall ? _buildSmallLayout() : _buildLargeLayout(),
      ),
    );
  }

  Widget _buildSmallLayout() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(weather.icon, size: 28, color: Colors.orange),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              weather.city,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  "${weather.temperature}°",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  weather.condition,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLargeLayout() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(weather.icon, size: 65, color: Colors.orange),
        const SizedBox(height: 14),
        Text(
          weather.city,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(
          "${weather.temperature}°",
          style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        Text(
          weather.condition,
          style: const TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ],
    );
  }
}
