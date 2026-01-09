import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  final double stars;

  const StarsChip({super.key, required this.stars});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: const Icon(Icons.star, size: 18, color: Colors.orange),
      label: Text(stars.toStringAsFixed(1)),
    );
  }
}
