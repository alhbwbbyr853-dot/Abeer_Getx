import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:impact30/controllers//points_controller.dart';
import 'package:impact30/controllers//challenge_controller.dart';
import 'package:get_storage/get_storage.dart';
import 'package:impact30/utils/messages.dart';
import 'package:impact30/views/home_screen.dart';
import 'package:impact30/views/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(); // تهيئة GetStorage هنا قبل تشغيل التطبيق
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'app_title'.tr,
      debugShowCheckedModeBanner: false,
      translations: Messages(),
      locale: Locale('ar', 'SA'), // اللغة الافتراضية
      fallbackLocale: Locale('en', 'US'), // لغة الاحتياط
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.teal,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
        ),
      ),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => SplashScreen()),
        GetPage(name: '/home', page: () => HomeScreen()),
      ],
    );
  }
}
/*
// هذا الكود يجعل الأيقونة تظهر تدريجياً من الصفر إلى حجمها الطبيعي
TweenAnimationBuilder<double>(
tween: Tween<double>(begin: 0.0, end: 1.0), // من حجم 0 إلى 1 (الحجم الطبيعي)
duration: Duration(milliseconds: 1000), // لمدة ثانية واحدة
builder: (context, scale, child) {
return Transform.scale(
scale: scale, // نطبق قيمة الـ scale المتغيرة هنا
child: Icon(Icons.rocket_launch, size: 100, color: Colors.white),
);
},
),*/