import 'package:flutter/material.dart';
import 'package:wheather_app/screens/setting_screen.dart';

class SettingsButton extends StatelessWidget {
  final double width;

  const SettingsButton({super.key, required this.width});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          barrierColor: Colors.black.withValues(alpha: 0.35),
          builder: (_) {
            return Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 70, right: 18),
                child: const SettingsScreen(),
              ),
            );
          },
        );
      },
      child: Icon(
        Icons.settings,
        color: Colors.white,
        size: width * 0.085,
      ),
    );
  }
}