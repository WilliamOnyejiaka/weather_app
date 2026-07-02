import 'dart:async';
import 'package:flutter/material.dart';
import 'package:weather_app/config/service_locator.dart';
import 'package:weather_app/constants/constants.dart';
import 'package:weather_app/repositories/weather_repository.dart';
import 'package:weather_app/state/weather_state.dart';
import 'package:weather_app/utils/location.dart';
import 'package:weather_app/widgets/weather_display.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen>
    with WidgetsBindingObserver {
  WeatherState _state = WeatherState();
  Timer? _refreshTimer;
  StreamSubscription<InternetStatus>? _connectivitySubscription;

  void _startTimer() {
    _refreshTimer?.cancel();
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => _refresh(),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
    _startTimer();

    _connectivitySubscription = InternetConnection().onStatusChange.listen((
      status,
    ) {
      final isConnected = status == InternetStatus.connected;
      if (isConnected) {
        _refresh();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _refreshTimer?.cancel();
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refresh();
      _startTimer();
    } else if (state == AppLifecycleState.paused) {
      _refreshTimer?.cancel();
    }
  }

  Future<void> _refresh() async {
    if (_state.status == RequestStatus.loading) return;
    final hasInternet = await InternetConnection().hasInternetAccess;

    if (!hasInternet) {
      if (_state.data == null) {
        setState(() {
          _state = _state.copyWith(
            status: RequestStatus.error,
            errorMessage: 'No internet connection',
          );
        });
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'No internet connection — showing last known weather',
            ),
          ),
        );
      }
      return;
    }

    if (_state.data == null) {
      setState(() => _state = _state.copyWith(status: RequestStatus.loading));
    }

    try {
      final position = await determinePosition();
      final weatherData = await getIt<WeatherRepository>().fetchCurrentWeather(
        lat: position.latitude,
        lon: position.longitude,
      );
      setState(() {
        _state = _state.copyWith(
          status: RequestStatus.success,
          data: weatherData,
        );
      });
    } catch (e) {
      if (_state.data == null) {
        setState(() {
          _state = _state.copyWith(
            status: RequestStatus.error,
            errorMessage: e.toString(),
          );
        });
      } else if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Refresh failed: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: switch (_state.status) {
                RequestStatus.initial || RequestStatus.loading => const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Just Chill',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      SizedBox(height: 18),
                      CircularProgressIndicator(color: Colors.purple),
                    ],
                  ),
                ),
                RequestStatus.error => Center(
                  child: Text('Error: ${_state.errorMessage}'),
                ),
                RequestStatus.success => WeatherDisplay(data: _state.data!),
              },
            ),
          ],
        ),
      ),
    );
  }
}
