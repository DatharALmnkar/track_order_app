import 'package:flutter/material.dart';
import 'package:track_order_app/constants/color.dart';
import 'package:track_order_app/models/driver_model.dart';

Widget buildDriverInfo(DriverModel driver) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: primaryColor.withOpacity(0.1)),
    ),
    child: Row(
      children: [
        CircleAvatar(
          backgroundColor: backgroundColor,
          child: Icon(Icons.person, color: primaryColor),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              driver.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              driver.vehicle,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.phone_in_talk_rounded, color: Colors.green),
          onPressed: () {}, 
        ),
      ],
    ),
  );
}
