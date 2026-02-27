import 'package:flutter/material.dart';

class ShimmerTile extends StatelessWidget {
  final double width;

  const ShimmerTile({super.key, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: width * 0.25,
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(24),
      ),
    );
  }
}