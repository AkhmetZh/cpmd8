import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherIllustration extends StatelessWidget {
  final WeatherType type;
  final double size;

  const WeatherIllustration({
    super.key,
    required this.type,
    this.size = 80,
  });

  IconData _iconForType() {
    switch (type) {
      case WeatherType.sunny:
        return Icons.wb_sunny_rounded;
      case WeatherType.cloudy:
        return Icons.cloud_rounded;
      case WeatherType.rainy:
        return Icons.grain_rounded;
      case WeatherType.storm:
        return Icons.thunderstorm_rounded;
      case WeatherType.snowy:
        return Icons.ac_unit_rounded;
      case WeatherType.windy:
        return Icons.air_rounded;
    }
  }

  List<Color> _gradientForType() {
    switch (type) {
      case WeatherType.sunny:
        return const [Color(0xFFFFD166), Color(0xFFFFA62B)];
      case WeatherType.cloudy:
        return const [Color(0xFFB8C0CC), Color(0xFF8796A5)];
      case WeatherType.rainy:
        return const [Color(0xFF5FA8D3), Color(0xFF1B4965)];
      case WeatherType.storm:
        return const [Color(0xFF6C63FF), Color(0xFF2B2D42)];
      case WeatherType.snowy:
        return const [Color(0xFFDFF6FF), Color(0xFF8ECAE6)];
      case WeatherType.windy:
        return const [Color(0xFF9AD1D4), Color(0xFF3D5A80)];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _gradientForType(),
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(
        _iconForType(),
        color: Colors.white,
        size: size * 0.55,
      ),
    );
  }
}