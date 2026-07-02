import 'package:weather_app/constants/constants.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather.freezed.dart';

@freezed
sealed class Weather with _$Weather {
  const Weather._();

  const factory Weather({
    required double temperature,
    required WeatherCondition condition,
    required int rawCode,
  }) = _Weather;

  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json['current_weather'] as Map<String, dynamic>;
    final int code = current['weathercode'] as int;

    return Weather(
      temperature: (current['temperature'] as num).toDouble(),
      rawCode: code,
      condition: _mapCodeToCondition(code),
    );
  }

  static WeatherCondition _mapCodeToCondition(int code) {
    if (code == 0 || code == 1) return WeatherCondition.sunny;
    if (code == 2 || code == 3) return WeatherCondition.cloudy;
    if (code == 45 || code == 48) return WeatherCondition.foggy;
    if ((code >= 51 && code <= 67) || (code >= 80 && code <= 82)) {
      return WeatherCondition.rainy;
    }
    if ((code >= 71 && code <= 77) || (code >= 85 && code <= 86)) {
      return WeatherCondition.snowy;
    }
    if (code >= 95) return WeatherCondition.thunderstorm;

    return WeatherCondition.unknown;
  }
}
