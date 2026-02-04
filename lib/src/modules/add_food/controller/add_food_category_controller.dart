import 'package:food_delivery_app_chef/src/modules/add_food/model/category_model.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/provider/category_provider.dart';
import 'package:get/get.dart';

class AddFoodCategoryController extends GetxController {
  final _categoryProvider = CategoryProvider();
  final _categoryList = <CategoryModel>[].obs;
  
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _getCategory();
  }

  Future<void> _getCategory() async {
    try {
      isLoading.value = true;
      final categories = await _categoryProvider.getCategories();
      _categoryList.value = categories
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
