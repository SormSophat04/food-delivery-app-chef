import 'package:food_delivery_app_chef/src/core/provider/api_provider.dart';
import 'package:food_delivery_app_chef/src/core/services/api_endpoint.dart';

class CategoryProvider {
  final ApiProvider _apiProvider = ApiProvider();

  Future<List> getCategory() async {
    final response = await _apiProvider.get(ApiEndpoint.categoryList);
    List<dynamic> data = response.data;
    return data;
  }
}
