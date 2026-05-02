import 'package:flutter/material.dart';


Widget buildErrorState(String message, dynamic viewModel) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.error_outline, size: 50, color: Colors.redAccent),
        Text(message, style: const TextStyle(color: Colors.redAccent)),
        TextButton(
          onPressed: viewModel.retrySearch,
          child: const Text("إعادة المحاولة"),
        ),
      ],
    ),
  );
}
