import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:food_delivery_app_chef/src/core/constants/app_colors.dart';
import 'package:food_delivery_app_chef/src/modules/dashboard/controller/dashboard_controller.dart';

class DashboardHeader extends GetView<DashboardController> {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Colors.white,
          radius: 22.r,
          child: Icon(Icons.menu, color: AppColors.blackColor),
        ),
        SizedBox(width: 16.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'LOCATION',
              style: TextStyle(
                color: AppColors.primaryColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: [
                Obx(
                  () => Text(
                    controller.selectedLocation.value,
                    style: TextStyle(
                      color: AppColors.greyColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                Icon(Icons.arrow_drop_down, color: AppColors.greyColor),
              ],
            ),
          ],
        ),
        Spacer(),
        CircleAvatar(
          backgroundColor: AppColors.greyColor.withOpacity(0.5),
          radius: 22.r,
          // Placeholder for profile image
        ),
      ],
    );
  }
}
