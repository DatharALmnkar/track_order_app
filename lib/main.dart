import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // 1. استيراد حزمة Firebase Core
import 'package:track_order_app/screens/order_tracking_screen.dart';
import 'firebase_options.dart'; // 2. استيراد الملف السحري الذي تم إنشاؤه

void main() async {
  // 3. تأكد من تهيئة الـ Widgets قبل أي شيء آخر
  WidgetsFlutterBinding.ensureInitialized();

  // 4. قم بتهيئة Firebase باستخدام الإعدادات الافتراضية لمنصتك
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: OrderTrackingScreen(),
    );
  }
}
