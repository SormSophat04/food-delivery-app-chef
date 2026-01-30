import 'package:food_delivery_app_chef/src/modules/add_food/model/food_model.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/provider/food_provider.dart';
import 'package:get/get.dart';

class AddFoodController extends GetxController {
  final _addFoodProvider = FoodProvider();
  var addFoodList = <FoodModel>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getFoodList();
  }

  void getFoodList() async {
    try {
      isLoading.value = true;
      final foods = await _addFoodProvider.getFoodList();
      addFoodList.value = foods.map((e) => FoodModel.fromJson(e)).toList();
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  void addFood(Map<String, dynamic> body) async {
    try {
      isLoading.value = true;
      final response = await _addFoodProvider.addFood(body);
      addFoodList.value = response;
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
