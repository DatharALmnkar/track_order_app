import 'package:flutter/material.dart';
import 'package:track_order_app/constants/color.dart';
import 'package:track_order_app/models/order_vm.dart';



Widget buildSearchHeader(OrderViewModel viewModel) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: primaryColor.withOpacity(0.08), blurRadius: 25),
        ],
      ),
      child: TextField(
        onChanged: (text) => viewModel.searchTermSink.add(text),
        decoration: InputDecoration(
          hintText: 'رقم التتبع (مثلاً: #12345)',
          prefixIcon: Icon(Icons.search_rounded, color: primaryColor),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 20,
          ),
        ),
      ),
    ),
  );
}
