import 'package:flutter/material.dart';

import '../data/dummy_weather.dart';
import '../utils/responsive.dart';
import '../widgets/background_container.dart';
import '../widgets/weather_card.dart';
import '../widgets/weather_header.dart';
import '../widgets/weather_illustration.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isSmall = Responsive.isSmallScreen(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackgroundContainer(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),

              const WeatherHeader(),

              const SizedBox(height: 10),

              const WeatherIllustration(),

              const SizedBox(height: 10),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: isSmall
                      ? ListView.separated(
                          itemCount: dummyWeather.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 16),
                          itemBuilder: (context, index) =>
                              WeatherCard(weather: dummyWeather[index]),
                        )
                      : GridView.builder(
                          itemCount: dummyWeather.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                childAspectRatio: 1.3,
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 20,
                              ),
                          itemBuilder: (context, index) =>
                              WeatherCard(weather: dummyWeather[index]),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
