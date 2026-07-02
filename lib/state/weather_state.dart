
import 'package:weather_app/constants/constants.dart';
import 'package:weather_app/models/weather.dart';

class WeatherState {
  final RequestStatus status;
  final Weather? data;
  final String? errorMessage;

  WeatherState({
    this.status = RequestStatus.initial,
    this.data,
    this.errorMessage,
  });

  WeatherState copyWith({
    RequestStatus? status,
    Weather? data,
    String? errorMessage,
  }) {
    return WeatherState(
      status: status ?? this.status,
      data: data ?? this.data,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
