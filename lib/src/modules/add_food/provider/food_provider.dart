import 'package:food_delivery_app_chef/src/core/provider/api_provider.dart';
import 'package:food_delivery_app_chef/src/core/services/api_endpoint.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/model/food_model.dart';

class FoodProvider {
  final ApiProvider _apiProvider = ApiProvider();

  Future<List> getFoodList() async {
    final response = await _apiProvider.get(ApiEndpoint.foodList);
    List<dynamic> data = response.data;
    return data;
  }

  Future<List<FoodModel>> addFood(Map<String, dynamic> body) async {
    final response = await _apiProvider.post(ApiEndpoint.addFood, body: body);
    List<FoodModel> data = response.data;
    return data;
  }
}
