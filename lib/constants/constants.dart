enum WeatherCondition {
  sunny,
  cloudy,
  foggy,
  rainy,
  snowy,
  thunderstorm,
  unknown;

  String get displayName {
    switch (this) {
      case WeatherCondition.sunny:
        return 'Sunny';
      case WeatherCondition.cloudy:
        return 'Cloudy';
      case WeatherCondition.foggy:
        return 'Foggy';
      case WeatherCondition.rainy:
        return 'Rainy';
      case WeatherCondition.snowy:
        return 'Snowy';
      case WeatherCondition.thunderstorm:
        return 'Thunderstorm';
      case WeatherCondition.unknown:
        return 'Unknown';
    }
  }
}


enum RequestStatus { initial, loading, success, error }
