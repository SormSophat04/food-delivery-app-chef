import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery_app_chef/src/core/constants/app_colors.dart';
import 'package:food_delivery_app_chef/src/core/widgets/custom_button.dart';
import 'package:food_delivery_app_chef/src/core/widgets/custom_checkbox.dart';
import 'package:food_delivery_app_chef/src/core/widgets/custom_text_field.dart';
import 'package:food_delivery_app_chef/src/core/widgets/custom_topbar.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/controller/add_food_controller.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/widgets/custom_dropdown.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/widgets/custom_main_text.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/widgets/custom_upload_food.dart';
import 'package:get/get.dart';

class AddFoodView extends GetView<AddFoodController> {
  const AddFoodView({super.key});

  @override
  Widget build(BuildContext context) {
    bool isPickup = true; // Define Data
    final List<FoodCategory> categories = [
      FoodCategory(
        id: '1',
        name: 'Fast Food',
        icon: Icons.fastfood,
        color: Colors.orange,
      ),
      FoodCategory(
        id: '2',
        name: 'Pizza',
        icon: Icons.local_pizza,
        color: Colors.redAccent,
      ),
      FoodCategory(
        id: '3',
        name: 'Dessert',
        icon: Icons.icecream,
        color: Colors.pinkAccent,
      ),
      FoodCategory(
        id: '4',
        name: 'Healthy',
        icon: Icons.eco,
        color: Colors.green,
      ),
    ];

    FoodCategory? selectedCategory;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 120.h),
                  _buildFoodNameSession(),
                  SizedBox(height: 20.h),
                  _buildCategorySession(
                    category: categories,
                    selectedCategory: selectedCategory,
                    onChanged: (FoodCategory? value) {
                      selectedCategory = value;
                    },
                  ),
                  SizedBox(height: 20.h),
                  _buildUploadSession(),
                  SizedBox(height: 20.h),
                  _buildPriceSession(isPickup: isPickup),
                  SizedBox(height: 20.h),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: CustomMainText(text: 'INGRIDIENTS'),
                      ),
                      SizedBox(height: 10.h),
                      _buildIngridientBasic(),
                      SizedBox(height: 10.h),
                      _buildIngridientFruit(),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  _buildDetialFoodSession(),
                  SizedBox(height: 120.h),
                ],
              ),
            ),
          ),
          Positioned(
            top: 50.h,
            left: 0,
            right: 0,
            child: CustomTopbar(
              title: 'Add Food',
              actionIcon1: '',
              bgColor: Colors.transparent,
              cartNumber: '',
              actionIcon2: '',
            ),
          ),
          Positioned(
            bottom: 20.h,
            left: 16.w,
            right: 16.w,
            child: CustomButton(text: 'Save'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetialFoodSession() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomMainText(text: 'DETAILS OF FOOD'),
              SizedBox(height: 10.h),
              Container(
                height: 160.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: Colors.grey.shade300),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIngridientBasic() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomMainText(text: 'Basic'),
              Text(
                'See all',
                style: TextStyle(color: Colors.deepOrange, fontSize: 14.sp),
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 100.h,
          width: double.infinity,
          child: ListView.builder(
            itemCount: 8,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 6.w),
                child: Column(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.primaryColor.withOpacity(0.2),
                      radius: 24.r,
                      child: Padding(
                        padding: EdgeInsets.all(14.0.r),
                        child: Image.asset(
                          'assets/icons/user (1).png',
                          color: AppColors.primaryColor,
                          width: 24.w,
                          height: 24.h,
                        ),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      'Salt',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Sen',
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildIngridientFruit() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomMainText(text: 'Basic'),
              Text(
                'See all',
                style: TextStyle(color: Colors.deepOrange, fontSize: 14.sp),
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 100.h,
          width: double.infinity,
          child: ListView.builder(
            itemCount: 8,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 6.w),
                child: Column(
                  children: [
                    CircleAvatar(
                      // ignore: deprecated_member_use
                      backgroundColor: AppColors.primaryColor.withOpacity(0.2),
                      radius: 24.r,
                      child: Padding(
                        padding: EdgeInsets.all(14.0.r),
                        child: Image.asset(
                          'assets/icons/user (1).png',
                          color: AppColors.primaryColor,
                          width: 24.w,
                          height: 24.h,
                        ),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      'Salt',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Sen',
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPriceSession({required bool isPickup}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomMainText(text: 'PRICE'),
          SizedBox(height: 10.h),
          Row(
            children: [
              Expanded(
                child: CustomTextField(obscureText: false, hintText: '\$XX'),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: CustomCheckbox(
                  value: isPickup,
                  label: 'Pickup',
                  onTap: () {},
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: CustomCheckbox(
                  value: !isPickup,
                  label: 'Delivery',
                  onTap: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUploadSession() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomMainText(text: 'UPLOAD PHOTO/VIDEO'),
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 120.h,
          width: double.infinity,
          child: ListView.builder(
            itemCount: 5,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            itemBuilder: (context, index) {
              return CustomUploadFood();
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategorySession({
    required List<FoodCategory> category,
    required FoodCategory? selectedCategory,
    required ValueChanged<FoodCategory?> onChanged,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CustomMainText(text: 'CATEGORY'),
          SizedBox(height: 10.h),
          CustomDropdown(
            items: category,
            value: selectedCategory,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildFoodNameSession() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CustomMainText(text: 'ITEM NAME'),
          SizedBox(height: 10.h),
          CustomTextField(obscureText: false, hintText: 'Enter your food'),
        ],
      ),
    );
  }
}
