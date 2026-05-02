import 'package:flutter/material.dart';
import 'package:track_order_app/constants/color.dart';
import 'package:track_order_app/widgets/buildEmptyState.dart';
import 'package:track_order_app/widgets/buildErrorState.dart';
import 'package:track_order_app/widgets/buildOrderDetails.dart';
import 'package:track_order_app/widgets/build_search_header.dart';
import '../models/order_vm.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  late final OrderViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = OrderViewModel();
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          title: const Text(
            'تتبع الطلب الذكي',
            style: TextStyle(fontWeight: FontWeight.w900),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Column(
          children: [
            buildSearchHeader(viewModel),
            Expanded(
              child: StreamBuilder<OrderState>(
                stream: viewModel.orderStateStream,
                builder: (context, snapshot) {
                  final state = snapshot.data;
                  if (state is OrderStateLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is OrderStateNotFound) {
                    return buildEmptyState("لم يتم العثور على طلب بهذا الرقم.");
                  } else if (state is OrderStateError) {
                    return buildErrorState(state.message, viewModel);
                  } else if (state is OrderStateData) {
                    return buildOrderDetails(state);
                  } else {
                    return buildEmptyState(
                      "أدخل رقم التتبع لمتابعة طلبك لحظة بلحظة.",
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
