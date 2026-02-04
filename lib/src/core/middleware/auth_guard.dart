import 'package:flutter/material.dart';
import 'package:food_delivery_app_chef/src/modules/auth/controller/auth_controller.dart';
import 'package:get/get.dart';

class AuthGuard extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final auth = Get.find<AuthController>();
    return auth.isLoggedIn.value ? null : const RouteSettings(name: '/login');
  }
}
