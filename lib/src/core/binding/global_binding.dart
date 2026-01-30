import 'package:food_delivery_app_chef/src/modules/add_food/controller/add_food_controller.dart';
import 'package:get/get.dart';

class GlobalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddFoodController());
  }
}
