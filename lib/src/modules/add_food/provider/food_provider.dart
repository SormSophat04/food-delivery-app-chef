import 'package:food_delivery_app_chef/src/core/provider/api_provider.dart';
import 'package:food_delivery_app_chef/src/core/services/api_endpoint.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/model/food_model.dart';

class FoodProvider {
  final ApiProvider _apiProvider = ApiProvider();

  //Get All
  Future<List<FoodModel>> getFoods() async {
    final response = await _apiProvider.get(ApiEndpoint.foodList);
    return (response.data as List).map((e) => FoodModel.fromJson(e)).toList();
  }

  //Get by ID
  Future<List<FoodModel>> getFoodById(int id) async {
    final response = await _apiProvider.get('${ApiEndpoint.foodList}/$id');
    return (response.data as List).map((e) => FoodModel.fromJson(e)).toList();
  }

  //Create Food
  Future<void> createFood(FoodModel food) async {
    final body = food.toJson(includeId: false)
      ..removeWhere((key, value) => value == null);
    await _apiProvider.post(ApiEndpoint.foodList, body: body);
  }

  //Update Food
  Future<void> updateFood(FoodModel food) async {
    await _apiProvider.put('${ApiEndpoint.foodList}/${food.id}', body: food.toJson());
  }

  //Delete Food
  Future<void> deleteFood(int id) async {
    await _apiProvider.delete('${ApiEndpoint.foodList}/$id');
  }
}
