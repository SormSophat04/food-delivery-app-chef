import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery_app_chef/src/core/constants/app_colors.dart';

class DashboardPopularItems extends StatelessWidget {
  const DashboardPopularItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Popular Items This Weeks',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.blackColor,
              ),
            ),
            Text(
              'See All',
              style: TextStyle(
                color: AppColors.primaryColor,
                fontSize: 12.sp,
                decoration: TextDecoration.underline,
              ),
            ),
          ],
        ),
        SizedBox(height: 15.h),
        SizedBox(
          height: 150.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            itemBuilder: (context, index) {
              return Container(
                width: 140.w,
                margin: EdgeInsets.only(right: 15.w),
                decoration: BoxDecoration(
                  color: Colors.blueGrey[200], // Placeholder color
                  borderRadius: BorderRadius.circular(20.r),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
