import 'package:get_it/get_it.dart';
import 'package:talker/talker.dart';
import 'package:weather_app/repositories/weather_repository.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  getIt.registerLazySingleton<Talker>(() => Talker());
  getIt.registerLazySingleton<WeatherRepository>(
    () => WeatherRepository(getIt<Talker>()),
  );
}
