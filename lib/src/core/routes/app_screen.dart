import 'package:food_delivery_app_chef/src/core/middleware/auth_guard.dart';
import 'package:food_delivery_app_chef/src/core/routes/app_route.dart';
import 'package:food_delivery_app_chef/src/core/widgets/custom_bottom_nav_bar.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/binding/add_food_binding.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/view/add_food_view.dart';
import 'package:food_delivery_app_chef/src/modules/auth/view/toggle_screen.dart';
import 'package:get/get.dart';

class AppScreen {
  static final screens = [
    GetPage(
      name: AppRoute.bottomnavbar,
      page: () => const CustomBottomNavBar(),
      middlewares: [AuthGuard()],
    ),
    GetPage(name: AppRoute.login, page: () => ToggleScreen()),
    GetPage(
      name: AppRoute.addfood,
      page: () => AddFoodView(),
      binding: AddFoodBinding(),
    ),
  ];
}
