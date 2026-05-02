import 'package:flutter/material.dart';
import 'package:track_order_app/constants/color.dart';

Widget buildTimelineTile(
  String title,
  String subtitle,
  bool isCompleted,
  bool hasNext,
) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Column(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: isCompleted ? Colors.green : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: isCompleted ? Colors.green : Colors.grey.shade300,
                width: 2,
              ),
            ),
            child: isCompleted
                ? const Icon(Icons.check, size: 12, color: Colors.white)
                : null,
          ),
          if (hasNext)
            Container(
              width: 2,
              height: 40,
              color: isCompleted ? Colors.green : Colors.grey.shade300,
            ),
        ],
      ),
      const SizedBox(width: 15),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isCompleted ? accentColor : Colors.grey,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    ],
  );
}
