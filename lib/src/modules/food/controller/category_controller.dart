import 'package:food_delivery_app_chef/src/modules/food/model/category_model.dart';
import 'package:food_delivery_app_chef/src/modules/food/provider/category_provider.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  final _categoryProvider = CategoryProvider();
  final categoryList = <CategoryModel>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getCategory();
  }

  Future<void> getCategory() async {
    try {
      isLoading.value = true;
      final categories = await _categoryProvider.getCategory();
      categoryList.value = categories.map((e) => CategoryModel.fromJson(e)).toList();
      categoryList.insert(0, CategoryModel(id: 0, name: 'All', createdAt: DateTime.now().toString()));
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
