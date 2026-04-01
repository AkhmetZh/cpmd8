import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/widgets/weather_illustration.dart';

class ForecastItem extends StatelessWidget {
  final ForecastModel forecast;

  const ForecastItem({
    super.key,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE6EEF5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            forecast.day,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          WeatherIllustration(
            type: forecast.type,
            size: 46,
          ),
          const SizedBox(height: 10),
          Text(
            '${forecast.temperature}°C',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF102A43),
            ),
          ),
        ],
      ),
    );
  }
}