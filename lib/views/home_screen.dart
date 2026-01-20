import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:impact30/controllers/challenge_controller.dart';
import 'package:impact30/views/drawer.dart';  // لاستخدام الدرور الخاص بنا

class HomeScreen extends StatelessWidget {

  final ChallengeController challengeCtrl = Get.find(); // استدعاء الكنترولر

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("app_title".tr),
        centerTitle: true,
      ),
      drawer: MyDrawer(), // الدرور الخاص بنا
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // العداد التنازلي بشكل دائري
              Obx(() => Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: CircularProgressIndicator(
                      value: challengeCtrl.timeLeft.value / 30,
                      strokeWidth: 10,
                      color: Colors.orange,
                      backgroundColor: Colors.grey[200],
                    ),
                  ),
                  Text(
                    "${challengeCtrl.timeLeft.value}",
                    style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
                  ),
                ],
              )),
              SizedBox(height: 50),
              // نص التحدي
              Obx(() => Text(
                challengeCtrl.currentChallenge.value,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              )),
              SizedBox(height: 30),
              // زر التحكم
              Obx(() => !challengeCtrl.isStarted.value
                  ? ElevatedButton(
                onPressed: challengeCtrl.startChallenge,
                child: Text("start_challenge".tr),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  textStyle: TextStyle(fontSize: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 5,
                ),
              )
                  : ElevatedButton(
                onPressed: () => challengeCtrl.stopChallenge(true), // تم الإكمال
                child: Text("challenge_done".tr),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  textStyle: TextStyle(fontSize: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 5,
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}
