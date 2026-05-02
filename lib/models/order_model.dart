
import 'package:cloud_firestore/cloud_firestore.dart';


class OrderModel {
  final String id;
  final String status;
  final DateTime orderTime;
  final String? driverId; 

  OrderModel({required this.id, required this.status, required this.orderTime, this.driverId});

  factory OrderModel.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return OrderModel(
      id: doc.id,
      status: data['status'] ?? 'غير معروف',
      orderTime: (data['orderTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      driverId: data['driverId'], 
    );
  }
}