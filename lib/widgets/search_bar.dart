import 'package:flutter/material.dart';
import 'package:wheather_app/screens/search_screen.dart';

class SearchBarWidget extends StatelessWidget {
  final double width;

  const SearchBarWidget({super.key, required this.width});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SearchScreen()),
        );
      },
      child: Container(
        width: width * 0.78,
        height: width * 0.13,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
        ),
        padding: EdgeInsets.symmetric(horizontal: width * 0.04),
        child: Row(
          children: [
            Icon(Icons.search, color: Colors.white70, size: width * 0.06),
            SizedBox(width: width * 0.03),
            Text(
              "Search city...",
              style: TextStyle(
                color: Colors.white70,
                fontSize: width * 0.04,
              ),
            ),
          ],
        ),
      ),
    );
  }
}