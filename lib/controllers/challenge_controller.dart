import 'dart:async';
import 'package:get/get.dart';
import 'package:impact30/controllers/points_controller.dart'; // نحتاج كنترولر النقاط
 import 'package:flutter/material.dart';

class ChallengeController extends GetxController {
  var timeLeft = 30.obs;
  var isStarted = false.obs;
  Timer? _timer;

  // نضع هنا التحديات لسهولة التغيير
  var currentChallenge = "daily_challenge".tr.obs;

  void startChallenge() {
    isStarted.value = true;
    timeLeft.value = 30;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (timeLeft.value > 0) {
        timeLeft.value--;
      } else {
        stopChallenge(false); // لم يكمل التحدي
      }
    });
  }

  void stopChallenge(bool completed) {
    _timer?.cancel();
    isStarted.value = false;
    if (completed) {
      Get.find<PointsController>().addPoints(10); // إضافة 10 نقاط عند النجاح
      Get.snackbar("رائع!", "أضفت 10 نقاط لرصيدك 🌟",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green, colorText: Colors.white);
    } else {
      Get.snackbar("انتهى الوقت", "حاول مجدداً في التحدي القادم!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red, colorText: Colors.white);
    }
    // يمكنك هنا تغيير التحدي لليوم التالي أو تحميل تحدي جديد
    // currentChallenge.value = "تحدي جديد: ساعد شخصًا محتاجًا";
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}

