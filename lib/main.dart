import 'package:digiofficer/Auth/auth_wrapper.dart';
import 'package:digiofficer/Auth/login.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Digital Krishi Officer',
      theme: ThemeData(
        primarySwatch: MaterialColor(0xFF4CAF50, {
          50: KrishiColors.lightGreen.withOpacity(0.1),
          100: KrishiColors.lightGreen.withOpacity(0.2),
          200: KrishiColors.lightGreen.withOpacity(0.3),
          300: KrishiColors.lightGreen.withOpacity(0.4),
          400: KrishiColors.lightGreen.withOpacity(0.5),
          500: KrishiColors.primaryGreen,
          600: KrishiColors.darkGreen.withOpacity(0.8),
          700: KrishiColors.darkGreen.withOpacity(0.9),
          800: KrishiColors.darkGreen,
          900: Color(0xFF1B5E20),
        }),
        fontFamily: 'Roboto',
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: AuthWrapper(),
      debugShowCheckedModeBanner: false,
    );
  }
}

