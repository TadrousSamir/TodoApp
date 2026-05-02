import 'package:firebaseproject/feature/auth/test_login_screen.dart';
import 'package:firebaseproject/feature/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../config/secure_storage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  final storage = SecureStorageService();

  @override
  void initState() {
    super.initState();


    Future.delayed(const Duration(seconds: 3), () async {
      final uid = await storage.getUid();
      if (uid != null) {
        Get.off(() => HomeScreen());
      } else {
        Get.off(() => LoginScreen());
      }
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon Container
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: const Color(0xFF2C2C2E),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: const Color(0xFF3A3A3C),
                  width: 0.5,
                ),
              ),
              child: const Icon(
                Icons.checklist_rounded,
                color: Colors.white,
                size: 44,
              ),
            ),

            const SizedBox(height: 20),

            // App Name
            const Text(
              'My Tasks',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.5,
              ),
            ),

            const SizedBox(height: 6),

            // Subtitle
            const Text(
              'Stay organized, stay focused',
              style: TextStyle(
                color: Color(0xFF888888),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),


          ],
        ),
      ),
    );
  }
}

