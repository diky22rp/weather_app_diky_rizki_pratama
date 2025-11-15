import 'package:flutter/material.dart';

class Responsive {
  static bool isSmallScreen(BuildContext context) =>
      MediaQuery.of(context).size.width <= 600;

  static bool isLargeScreen(BuildContext context) =>
      MediaQuery.of(context).size.width > 600;
}
