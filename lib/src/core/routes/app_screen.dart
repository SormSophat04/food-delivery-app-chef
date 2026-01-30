import 'package:food_delivery_app_chef/src/core/routes/app_route.dart';
import 'package:food_delivery_app_chef/src/core/widgets/custom_bottom_nav_bar.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/view/add_food_view.dart';
import 'package:get/get.dart';

class AppScreen {
  static final screens = [
    GetPage(
      name: AppRoute.addfood,
      page: () => const AddFoodView(),
    ),
    GetPage(
      name: AppRoute.bottomnavbar,
      page: () => const CustomBottomNavBar(),
    ),
  ];
}