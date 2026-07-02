import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const WeatherHomeScreen(),
    );
  }
}

class WeatherHomeScreen extends StatelessWidget {
  const WeatherHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1C1E), // Subtle dark background
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF23262B), Color(0xFF121316)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 16),
                _buildHeader(),
                const Spacer(),
                _buildWeatherIllustration(),
                const SizedBox(height: 20),
                _buildTemperatureDisplay(),
                const Spacer(),
                _buildWeatherMetricsCard(),
                const SizedBox(height: 24),
                _buildHourlyForecastHeader(),
                const SizedBox(height: 16),
                _buildHourlyForecastList(),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // MARK: - Top Header (Location & Status)
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Menu Button
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: const Icon(Icons.grid_view_rounded, size: 20),
        ),
        // Location and Updating Badge
        Column(
          children: [
            Row(
              children: const [
                Icon(Icons.location_on, size: 18, color: Colors.white),
                SizedBox(width: 6),
                Text(
                  'Minsk',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: Colors.amber,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'Updating',
                    style: TextStyle(fontSize: 11, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
        // More Options Button
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: const Icon(Icons.more_vert, size: 20),
        ),
      ],
    );
  }

  // MARK: - Weather Hero Art
  Widget _buildWeatherIllustration() {
    // Note: To match "Weather App (Dark Version).jpeg" perfectly, swap this 
    // placeholder with a stacked image asset featuring shadows/glows.
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Soft backglow
          Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.amber.withOpacity(0.15),
            ),
          ),
          const Icon(
            Icons.thunderstorm_rounded,
            size: 160,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  // MARK: - Core Temperature Text
  Widget _buildTemperatureDisplay() {
    return Column(
      children: const [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '23',
              style: TextStyle(
                fontSize: 86,
                fontWeight: FontWeight.w600,
                letterSpacing: -2,
              ),
            ),
            // Padding(
            //   padding: EdgeInsets.top(),
            //   child: Text(
            //     '°',
            //     style: TextStyle(fontSize: 45, fontWeight: FontWeight.w300),
            //   ),
            // ),
          ],
        ),
        Text(
          'Thunderclouds',
          style: TextStyle(
            fontSize: 18,
            color: Colors.white60,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  // MARK: - Main Information Card (Wind, Humidity, Rain)
  Widget _buildWeatherMetricsCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2125),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.03)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildMetricItem(Icons.air, '13 km/h', 'Wind'),
          _buildVerticalDivider(),
          _buildMetricItem(Icons.water_drop_outlined, '24%', 'Humidity'),
          _buildVerticalDivider(),
          _buildMetricItem(Icons.umbrella_outlined, '87%', 'Rain'),
        ],
      ),
    );
  }

  Widget _buildMetricItem(IconData icon, String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 20, color: Colors.white70),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(color: Colors.white38, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: 30,
      width: 1,
      color: Colors.white10,
    );
  }

  // MARK: - Forecast section header
  Widget _buildHourlyForecastHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Today',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Row(
          children: const [
            Text(
              '7 days',
              style: TextStyle(fontSize: 13, color: Colors.white38),
            ),
            Icon(Icons.chevron_right, size: 16, color: Colors.white38),
          ],
        ),
      ],
    );
  }

  // MARK: - Horizontal Hourly List
  Widget _buildHourlyForecastList() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildHourlyItem('23°', Icons.cloud_upload_outlined, '10:00', false),
        _buildHourlyItem('21°', Icons.flash_on, '11:00', true), // Highlighted active item
        _buildHourlyItem('22°', Icons.cloud_upload_outlined, '12:00', false),
        _buildHourlyItem('19°', Icons.nightlight_round, '01:00', false),
      ],
    );
  }

  Widget _buildHourlyItem(String temp, IconData icon, String time, bool isActive) {
    return Container(
      width: 68,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: isActive ? Colors.transparent : const Color(0xFF1E2125),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isActive ? Colors.blueAccent.withOpacity(0.5) : Colors.transparent,
        ),
        gradient: isActive
            ? const LinearGradient(
                colors: [Color(0xFF2A82FE), Color(0xFF0243C9)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )
            : null,
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: Colors.blueAccent.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                )
              ]
            : null,
      ),
      child: Column(
        children: [
          Text(
            temp,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isActive ? Colors.white : Colors.white70,
            ),
          ),
          const SizedBox(height: 10),
          Icon(
            icon,
            size: 22,
            color: isActive ? Colors.amber : Colors.white60,
          ),
          const SizedBox(height: 10),
          Text(
            time,
            style: TextStyle(
              fontSize: 11,
              color: isActive ? Colors.white.withOpacity(0.8) : Colors.white38,
            ),
          ),
        ],
      ),
    );
  }
}