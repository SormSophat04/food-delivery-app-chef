import 'dart:io';

import 'package:dio/dio.dart';
import 'package:food_delivery_app_chef/src/core/widgets/success_dialog.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/model/category_model.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/model/food_model.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/provider/category_provider.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/provider/food_provider.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddFoodController extends GetxController {
  final _foodProvider = FoodProvider();
  final _categoryProvider = CategoryProvider();

  var categoryList = <CategoryModel>[].obs;
  var foods = <FoodModel>[].obs;

  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var selectedCategory = 0.obs;

  File? imageFile;

  @override
  void onInit() {
    super.onInit();
    getCategory();
  }

  void updateSelectedCategory(int index) {
    selectedCategory.value = index;
  }

  Future pickerImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      imageFile = File(image.path);
    }
  }

  Future<void> getCategory() async {
    try {
      isLoading.value = true;
      categoryList.value = await _categoryProvider.getCategories();
    } on DioException catch (e) {
      print('Error data: ${e.response?.data}');
    } finally {
      isLoading.value = false;
    }
  }

  //Get all
  Future<void> getFoods() async {
    try {
      isLoading.value = true;
      foods.value = await _foodProvider.getFoods();
    } on DioException catch (e) {
      print('Error data: ${e.response?.data}');
    } finally {
      isLoading.value = false;
    }
  }

  //Get by ID
  Future<void> getFoodById(int id) async {
    try {
      isLoading.value = true;
      foods.value = await _foodProvider.getFoodById(id);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  //Create food
  Future<void> createFood(FoodModel food) async {
    try {
      isLoading.value = true;
      await _foodProvider.createFood(food);
      await getFoods();
      Get.dialog(
        SuccessDialog(
          title: 'Success',
          message: 'Food created successfully',
          onPressed: () {
            Get.back();
            Get.back();
          },
        ),
      );
    } on DioException catch (e) {
      print('Error data: ${e.response?.data}');
    } finally {
      isLoading.value = false;
    }
  }

  //Update food
  Future<void> updateFood(FoodModel food) async {
    try {
      isLoading.value = true;
      await _foodProvider.updateFood(food);
      getFoods();
    } on DioException catch (e) {
      print('Error data: ${e.response?.data}');
    } finally {
      isLoading.value = false;
    }
  }

  //Delete food
  Future<void> deleteFood(int id) async {
    try {
      isLoading.value = true;
      await _foodProvider.deleteFood(id);
      getFoods();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
