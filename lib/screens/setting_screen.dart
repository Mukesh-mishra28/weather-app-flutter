import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    return Material(
      color: Colors.transparent,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            width: 220,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                /// °C OPTION
                ListTile(
                  horizontalTitleGap: 8,
                  minLeadingWidth: 10,
                  leading: provider.isCelsius
                      ? const Icon(Icons.check, color: Colors.white)
                      : const SizedBox(width: 24),

                  title: Row(
                    children: const [
                      Flexible(
                        child: Text(
                          "°C  Celsius",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),

                  onTap: () {
                    provider.setUnit(true);
                    Navigator.pop(context);
                  },
                ),

                /// °F OPTION
                ListTile(
                  horizontalTitleGap: 8,
                  minLeadingWidth: 10,
                  leading: !provider.isCelsius
                      ? const Icon(Icons.check, color: Colors.white)
                      : const SizedBox(width: 24),

                  /// 👇 FIXED: Text will never wrap now
                  title: Row(
                    children: const [
                      Flexible(
                        child: Text(
                          "°F  Fahrenheit",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),

                  onTap: () {
                    provider.setUnit(false);
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}