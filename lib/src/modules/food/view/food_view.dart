import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery_app_chef/src/core/constants/app_colors.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/controller/add_food_controller.dart';
import 'package:get/get.dart';

class FoodView extends GetView<AddFoodController> {
  const FoodView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Obx(
              () => ListView.builder(
                itemCount: controller.addFoodList.length,
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.only(
                  top: 120.h,
                  left: 16.w,
                  right: 16.w,
                  bottom: 100.h,
                ),
                itemBuilder: (context, index) {
                  return Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(bottom: 10.h),
                    height: 102.h,
                    child: Row(
                      children: [
                        _buildFoodImage(index, controller),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: Column(
                              children: [
                                _buildName(index, controller),
                                SizedBox(height: 10.h),
                                _buildPrice(index, controller),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(height: 110.h, color: AppColors.primaryColor),
          ),
        ],
      ),
    );
  }

  Widget _buildPrice(int index, AddFoodController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: 25.h,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            color: AppColors.primaryColor.withOpacity(0.2),
          ),
          child: Center(
            child: Text(
              'Breakfast',
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.primaryColor,
                fontFamily: 'Sen',
              ),
            ),
          ),
        ),
        Text(
          "\$${controller.addFoodList[index].price}",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackColor,
            fontFamily: 'Sen',
          ),
        ),
      ],
    );
  }

  Widget _buildName(int index, AddFoodController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          controller.addFoodList[index].name.toString(),
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.blackColor,
            fontFamily: 'Sen',
          ),
        ),
        Image.asset('assets/icons/menu.png', width: 20.w, height: 20.h),
      ],
    );
  }

  Widget _buildFoodImage(int index, AddFoodController controller) {
    return Container(
      width: 102.w,
      height: 102.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        image: DecorationImage(
          image: NetworkImage(controller.addFoodList[index].image.toString()),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
