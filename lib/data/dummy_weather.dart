import 'package:flutter/material.dart';

import '../models/weather_model.dart';

final List<WeatherModel> dummyWeather = [
  WeatherModel(
    city: "Jakarta",
    temperature: 31,
    condition: "Sunny",
    icon: Icons.wb_sunny,
  ),
  WeatherModel(
    city: "Bandung",
    temperature: 23,
    condition: "Cloudy",
    icon: Icons.cloud,
  ),
  WeatherModel(
    city: "Surabaya",
    temperature: 34,
    condition: "Hot",
    icon: Icons.local_fire_department,
  ),
];
