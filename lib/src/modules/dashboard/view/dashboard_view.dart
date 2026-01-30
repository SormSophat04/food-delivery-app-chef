import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery_app_chef/src/core/constants/app_colors.dart';
import 'package:food_delivery_app_chef/src/modules/dashboard/controller/dashboard_controller.dart';
import 'package:food_delivery_app_chef/src/modules/dashboard/widgets/dashboard_header.dart';
import 'package:food_delivery_app_chef/src/modules/dashboard/widgets/dashboard_popular_items.dart';
import 'package:food_delivery_app_chef/src/modules/dashboard/widgets/dashboard_revenue_chart.dart';
import 'package:food_delivery_app_chef/src/modules/dashboard/widgets/dashboard_reviews.dart';
import 'package:food_delivery_app_chef/src/modules/dashboard/widgets/dashboard_stats.dart';
import 'package:get/get.dart';

class DashboardView extends StatelessWidget {
  DashboardView({super.key});

  final DashboardController controller = Get.put(DashboardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.greyBtn,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DashboardHeader(),
              SizedBox(height: 24.h),
              DashboardStats(),
              SizedBox(height: 24.h),
              DashboardRevenueChart(),
              SizedBox(height: 24.h),
              DashboardReviews(),
              SizedBox(height: 24.h),
              DashboardPopularItems(),
              SizedBox(height: 80.h), // Bottom padding for nav bar
            ],
          ),
        ),
      ),
    );
  }
}
