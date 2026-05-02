import 'package:flutter/material.dart';
import 'package:track_order_app/models/order_vm.dart';
import 'package:track_order_app/widgets/buildDriverInfo.dart';
import 'package:track_order_app/widgets/buildOrderCard.dart';
import 'package:track_order_app/widgets/buildTimelineTile.dart';

Widget buildOrderDetails(OrderStateData state) {
  return ListView(
    padding: const EdgeInsets.all(24),
    children: [
     
      buildOrderCard(state.order),

      const SizedBox(height: 20),

     
      if (state.driver != null) buildDriverInfo(state.driver!),

      const SizedBox(height: 30),
      const Text(
        "حالة التوصيل",
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 20),
      buildTimelineTile("تم استلام الطلب", "نحن نجهز طلبك", true, true),
      buildTimelineTile(
        "في الطريق",
        "الشحنة مع المندوب",
        state.order.status == "في الطريق" || state.order.status == "تم التوصيل",
        true,
      ),
      buildTimelineTile(
        "تم التوصيل",
        "نتمنى أن تعجبك الخدمة",
        state.order.status == "تم التوصيل",
        false,
      ),
    ],
  );
}
