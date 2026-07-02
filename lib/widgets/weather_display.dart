import 'package:flutter/material.dart';
import 'package:weather_app/constants/constants.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_icons_animated/weather_icons_animated.dart';

class WeatherDisplay extends StatelessWidget {
  final Weather data;
  const WeatherDisplay({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 20),
            WeatherIcon(
              icon: WeatherIcons.named(switch (data.condition) {
                WeatherCondition.sunny => 'clear-day',
                WeatherCondition.cloudy => 'cloudy',
                WeatherCondition.foggy => 'fog',
                WeatherCondition.rainy => 'rain',
                WeatherCondition.snowy => 'snow',
                WeatherCondition.thunderstorm => 'thunderstorms',
                WeatherCondition.unknown => 'not-available',
              }),
              style: WeatherIconStyle.fill,
              format: WeatherIconFormat.lottie,
              size: 200,
            ),
            SizedBox(height: 18),

            Text(
              '${data.temperature}°C',
              style: const TextStyle(color: Colors.white, fontSize: 32),
            ),
          ],
        ),
      ),
    );
  }
}
