import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:impact30/controllers/challenge_controller.dart'; // لتهيئة الكنترولر مبكراً
import 'package:impact30/controllers/points_controller.dart';

class SplashScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    // تهيئة الكنترولرات هنا لضمان توفرها
    Get.put(ChallengeController());
    Get.put(PointsController());

    // الانتقال بعد 3 ثوانٍ
    Future.delayed(Duration(seconds: 3), () {
      Get.offNamed('/home');
    });

    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animation: ScaleTransition للرمز
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.0, end: 1.0),
              duration: Duration(milliseconds: 1000),
              builder: (context, scale, child) {
                return Transform.scale(
                  scale: scale,
                  child: Icon(Icons.rocket_launch, size: 100, color: Colors.white),
                );
              },
            ),
            SizedBox(height: 20),
            // Animation: FadeTransition للنص
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.0, end: 1.0),
              duration: Duration(milliseconds: 1500),
              builder: (context, opacity, child) {
                return Opacity(
                  opacity: opacity,
                  child: Text(
                    "app_title".tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 10),
            Text(
              "welcome_msg".tr,
              style: TextStyle(color: Colors.white70, fontSize: 18),
            ),
            SizedBox(height: 30),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
