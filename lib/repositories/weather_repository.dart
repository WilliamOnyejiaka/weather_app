import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:talker/talker.dart';
import 'package:weather_app/config/env.dart';
import 'package:weather_app/config/service_locator.dart';
import 'package:weather_app/config/talker.dart';
import 'package:weather_app/models/weather.dart';

class WeatherRepository {
  final Talker log;
  WeatherRepository(this.log);

  Future<Weather?> fetchCurrentWeather({
    required double lat,
    required double lon,
  }) async {
    const baseUrl = Env.openMeteoURL;
    final url = Uri.parse(
      '$baseUrl/forecast?latitude=$lat&longitude=$lon&current_weather=true',
    );

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        log.logCustom(HttpLog('Fetched weather for ($lat, $lon)'));
        return Weather.fromJson(jsonDecode(response.body));
      } else {
        log.logCustom(
          HttpLog(
            'Failed to load weather: Server error (${response.statusCode})',
          ),
        );
        return null;
      }
    } catch (e, st) {
      log.error('Failed to fetch weather', e, st);
      return null;
    }
  }
}

Future<Weather?> fetchCurrentWeather({
  required double lat,
  required double lon,
  Talker? talker,
}) async {
  final log = talker ?? getIt<Talker>();
  final url = Uri.parse(
    'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current_weather=true',
  );

  try {
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      log.logCustom(HttpLog("Fetched api data successfully"));
      return Weather.fromJson(data);
    } else {
      log.logCustom(
        HttpLog(
          'Failed to load weather: Server error (${response.statusCode})',
        ),
      );
      return null;
    }
  } catch (e, st) {
    log.error('Failed to fetch weather', e, st);
    return null;
  }
}
