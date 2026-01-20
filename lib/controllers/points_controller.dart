import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class PointsController extends GetxController {
  final box = GetStorage();
  var points = 0.obs;

  @override
  void onInit() {
    super.onInit();
    // يجب تهيئة GetStorage في main()
    points.value = box.read('user_points') ?? 0;
  }

  void addPoints(int p) {
    points.value += p;
    box.write('user_points', points.value);
  }

  String get rank {
    if (points.value < 50) return "beginner_rank".tr;
    if (points.value < 150) return "warrior_rank".tr;
    return "hero_rank".tr;
  }
}
