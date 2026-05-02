import 'package:cloud_firestore/cloud_firestore.dart';

class DriverModel {
  final String name;
  final String phone;
  final String vehicle;

  DriverModel({required this.name, required this.phone, required this.vehicle});

  factory DriverModel.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return DriverModel(
      name: data['name'] ?? 'سائق غير معروف',
      phone: data['phone'] ?? '',
      vehicle: data['vehicle'] ?? 'سيارة توصيل',
    );
  }
}
