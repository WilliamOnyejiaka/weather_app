import 'package:flutter/material.dart';
import 'package:weather_app/config/service_locator.dart';
import 'package:weather_app/screens/weather_screen.dart';

void main() async {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: WeatherScreen(),
    );
  }
}
