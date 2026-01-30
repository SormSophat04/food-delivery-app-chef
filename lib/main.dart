import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery_app_chef/src/core/binding/global_binding.dart';
import 'package:food_delivery_app_chef/src/core/routes/app_route.dart';
import 'package:food_delivery_app_chef/src/core/routes/app_screen.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialBinding: GlobalBinding(),
          initialRoute: AppRoute.bottomnavbar,
          getPages: AppScreen.screens,
        );
      },
    );
  }
}
