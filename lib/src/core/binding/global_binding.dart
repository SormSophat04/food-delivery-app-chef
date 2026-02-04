import 'package:food_delivery_app_chef/src/modules/add_food/controller/add_food_controller.dart';
import 'package:food_delivery_app_chef/src/modules/auth/controller/auth_controller.dart';
import 'package:food_delivery_app_chef/src/modules/food/controller/category_controller.dart';
import 'package:food_delivery_app_chef/src/modules/food/controller/food_controller.dart';
import 'package:get/get.dart';

class GlobalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthController());
    Get.lazyPut(() => AddFoodController());
    Get.lazyPut(() => FoodController());
    Get.lazyPut(() => CategoryController());
  }
}
