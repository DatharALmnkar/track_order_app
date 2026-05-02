import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import 'package:track_order_app/constants/color.dart';
import 'package:track_order_app/models/order_model.dart';
import 'package:track_order_app/widgets/buildQuickInfo.dart';

Widget buildOrderCard(OrderModel order) {
  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [primaryColor, primaryColor.withOpacity(0.8)],
      ),
      borderRadius: BorderRadius.circular(24),
    ),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("رقم الطلب", style: TextStyle(color: Colors.white70)),
            Text(
              order.id,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        const Divider(color: Colors.white24, height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            buildQuickInfo(
              Icons.calendar_today_rounded,
              "التاريخ",
              intl.DateFormat('yyyy-MM-dd').format(order.orderTime),
            ),
            buildQuickInfo(Icons.access_time_rounded, "الحالة", order.status),
          ],
        ),
      ],
    ),
  );
}
