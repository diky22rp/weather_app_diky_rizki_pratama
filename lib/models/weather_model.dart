import 'package:flutter/material.dart';

class WeatherModel {
  final String city;
  final int temperature;
  final String condition;
  final IconData icon;

  WeatherModel({
    required this.city,
    required this.temperature,
    required this.condition,
    required this.icon,
  });
}