import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wheather_app/providers/weather_provider.dart';
import 'package:wheather_app/screens/weather_details_screen.dart';
import 'package:wheather_app/widgets/shimmer_tile.dart';

class RecentCityTile extends StatelessWidget {
  final String city;
  final double width;

  const RecentCityTile({
    super.key,
    required this.city,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context, listen: false);

    return FutureBuilder(
      future: provider.fetchCityWeather(city),
      builder: (_, snapshot) {
        if (!snapshot.hasData) {
          return ShimmerTile(width: width);   // ✔ Now shimmer widget used
        }

        final data = snapshot.data!;
        final temp = provider.convertTemp(data.temperature).round();
        final condition = data.condition;
        final high = provider.convertTemp(data.tempMax).round();
        final low = provider.convertTemp(data.tempMin).round();

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => WeatherDetailsScreen(cityName: city),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      city,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: width * 0.055,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      condition,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: width * 0.035,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "H:$high°  L:$low°",
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: width * 0.033,
                      ),
                    ),
                  ],
                ),

                Text(
                  "$temp°",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: width * 0.10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}