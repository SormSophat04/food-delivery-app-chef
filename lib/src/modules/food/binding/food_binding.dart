import 'package:food_delivery_app_chef/src/modules/food/controller/food_controller.dart';
import 'package:get/get.dart';

class FoodBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FoodController());
  }
}
