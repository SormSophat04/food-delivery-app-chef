import 'package:food_delivery_app_chef/src/modules/food/model/food_model.dart';
import 'package:food_delivery_app_chef/src/modules/food/provider/food_provider.dart';
import 'package:get/get.dart';

class FoodController extends GetxController {
  final _foodProvider = FoodProvider();
  var foodList = <FoodModel>[].obs;
  var isLoading = true.obs;
  var selectedCategory = 0.obs;

  @override
  void onInit() {
    super.onInit();
    getFoodList();
  }

  Future<void> updateSelectedCategory(int index) async {
    selectedCategory.value = index;
    if (index == 0) {
      getFoodList();
    } else {
      getFoodByCategory(index.toString());
    }
  }

  Future<void> getFoodList() async {
    try {
      isLoading.value = true;
      final foods = await _foodProvider.getFoodList();
      foodList.value = foods.map((e) => FoodModel.fromJson(e)).toList();
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getFoodByCategory(String categoryId) async {
    try {
      isLoading.value = true;
      final foods = await _foodProvider.getFoodByCategory(categoryId);
      foodList.value = foods.map((e) => FoodModel.fromJson(e)).toList();
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
