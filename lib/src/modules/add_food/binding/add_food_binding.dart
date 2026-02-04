import 'package:food_delivery_app_chef/src/modules/add_food/controller/add_food_category_controller.dart';
import 'package:get/get.dart';

import '../controller/add_food_controller.dart';

class AddFoodBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddFoodController());
    Get.lazyPut(() => AddFoodCategoryController());
  }
}
