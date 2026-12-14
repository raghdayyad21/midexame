import 'package:flutter/material.dart';

class ChipMeal extends StatelessWidget {
  const ChipMeal({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Chip(
        label: Text(label),
        backgroundColor: const Color(0xFFBCE0FD),
        labelStyle: const TextStyle(color: Color(0xFF3B4A54), fontSize: 13),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),),
    );
  }
}