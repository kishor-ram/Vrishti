
import 'package:digiofficer/Auth/auth_wrapper.dart';
import 'package:digiofficer/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Start Flutter immediately.
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Vrishti',

      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primaryColor: const Color(0xFF4CAF50),
        scaffoldBackgroundColor: const Color(0xFFF9FFF9),
        fontFamily: 'Roboto',
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),

      home: const StartupGate(),
    );
  }
}

class StartupGate extends StatefulWidget {
  const StartupGate({super.key});

  @override
  State<StartupGate> createState() => _StartupGateState();
}

class _StartupGateState extends State<StartupGate> {

  bool _firebaseReady = false;
  bool _splashFinished = false;
  bool _navigated = false;

  Object? _firebaseError;

  @override
  void initState() {
    super.initState();

    // Firebase initializes while the splash animation plays.
    _initializeFirebase();
  }

  Future<void> _initializeFirebase() async {
    try {
      await Firebase.initializeApp();

      if (!mounted) return;

      setState(() {
        _firebaseReady = true;
        _firebaseError = null;
      });

      _navigateIfReady();

    } catch (error) {
      if (!mounted) return;

      setState(() {
        _firebaseError = error;
        _firebaseReady = false;
      });
    }
  }

  void _onSplashFinished() {
    _splashFinished = true;
    _navigateIfReady();
  }

  void _navigateIfReady() {
    if (!mounted ||
        !_firebaseReady ||
        !_splashFinished ||
        _navigated) {
      return;
    }

    _navigated = true;

    Get.offAll(
      () => AuthWrapper(),
      transition: Transition.fadeIn,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  Widget build(BuildContext context) {

    // Firebase initialization error.
    if (_firebaseError != null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF9FFF9),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                const Icon(
                  Icons.cloud_off_rounded,
                  size: 55,
                  color: Color(0xFF075C32),
                ),

                const SizedBox(height: 18),

                const Text(
                  'Unable to connect',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF075C32),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Please check your internet connection and try again.',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 22),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _firebaseError = null;
                    });

                    _initializeFirebase();
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Show animated splash immediately.
    return VrishTiSplashScreen(
      onFinished: _onSplashFinished,
    );
  }
}
