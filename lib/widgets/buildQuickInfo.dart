import 'package:flutter/material.dart';

Widget buildQuickInfo(IconData icon, String label, String value) {
  return Row(
    children: [
      Icon(icon, color: Colors.white70, size: 16),
      const SizedBox(width: 8),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    ],
  );
}
