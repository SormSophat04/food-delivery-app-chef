import 'package:food_delivery_app_chef/src/core/provider/api_provider.dart';
import 'package:food_delivery_app_chef/src/core/services/api_endpoint.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/model/category_model.dart';

class CategoryProvider {
  final ApiProvider _apiProvider = ApiProvider();

  Future<List<CategoryModel>> getCategories() async {
    final response = await _apiProvider.get(ApiEndpoint.categoryList);
    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  Future<List<CategoryModel>> getCategoryById(int id) async {
    final response = await _apiProvider.get('${ApiEndpoint.categoryList}/$id');
    return (response.data as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }

  Future<void> createCategory(CategoryModel category) async {
    final body = category.toJson()..removeWhere((key, value) => value == null);
    await _apiProvider.post(ApiEndpoint.categoryList, body: body);
  }

  Future<void> updateCategory(CategoryModel category) async {
    await _apiProvider.put(
      '${ApiEndpoint.categoryList}/${category.id}',
      body: category.toJson(),
    );
  }

  Future<void> deleteCategory(int id) async {
    await _apiProvider.delete('${ApiEndpoint.categoryList}/$id');
  }
}
