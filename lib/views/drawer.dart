import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:impact30/controllers/points_controller.dart';


class MyDrawer extends StatelessWidget {
  final PointsController pCtrl = Get.find();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Obx(() => UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: Colors.teal, // لون الدرور
              borderRadius: BorderRadius.only(bottomRight: Radius.circular(20)),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Text(pCtrl.points.value.toString(),
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.teal)),
            ),
            accountName: Text(pCtrl.rank, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            accountEmail: Text("score".tr, style: TextStyle(fontSize: 14)),
          )),
          ListTile(
            leading: Icon(Icons.emoji_events, color: Colors.amber),
            title: Text("achievements".tr),
            subtitle: Text("جمع 100 نقطة لفتح وسام السند"),
            onTap: () {
              // Get.toNamed('/achievements'); // إذا أردت شاشة منفصلة للإنجازات
              Get.back(); // إغلاق الدرور
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.language),
            title: Text("change_lang".tr),
            onTap: () {
              Get.updateLocale(Get.locale == Locale('ar', 'SA') ? Locale('en', 'US') : Locale('ar', 'SA'));
              Get.back();
            },
          ),
          Spacer(), // لدفع العناصر للأسفل
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text("Powered by Impact30", style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }
}
