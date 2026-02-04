import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_delivery_app_chef/src/core/constants/app_colors.dart';
import 'package:food_delivery_app_chef/src/core/widgets/custom_button.dart';
import 'package:food_delivery_app_chef/src/core/widgets/custom_checkbox.dart';
import 'package:food_delivery_app_chef/src/core/widgets/custom_text_field.dart';
import 'package:food_delivery_app_chef/src/core/widgets/custom_topbar.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/controller/add_food_controller.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/model/food_model.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/widgets/custom_dropdown.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/widgets/custom_main_text.dart';
import 'package:food_delivery_app_chef/src/modules/add_food/widgets/custom_upload_food.dart';
import 'package:food_delivery_app_chef/src/modules/auth/controller/auth_controller.dart';
import 'package:get/get.dart';

class AddFoodView extends GetView<AddFoodController> {
  AddFoodView({super.key});

  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageUrlController = TextEditingController();

  final AuthController authController = Get.find();


  @override
  Widget build(BuildContext context) {
    bool isPickup = true; // Define Data

    final selectedCategory = Rx<FoodCategory?>(null);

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
                  Obx(() {
                    List<FoodCategory> foodCategories = controller.categoryList
                        .map((c) {
                          return FoodCategory(
                            id: c.id.toString(),
                            name: c.name ?? '',
                            icon: _getIconForCategory(c.name),
                            color: _getColorForCategory(c.name),
                          );
                        })
                        .toList();

                    return _buildCategorySession(
                      category: foodCategories,
                      selectedCategory: selectedCategory.value,
                      onChanged: (FoodCategory? value) {
                        selectedCategory.value = value;
                      },
                    );
                  }),
                  SizedBox(height: 20.h),
                  _buildUploadSession(),
                  SizedBox(height: 20.h),
                  _buildImageTxtUrl(),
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
            child: CustomButton(
              // isLoading: controller.isLoading.value,
              text: 'Save',
              onTap: () => controller.createFood(
                FoodModel(
                  id: 0,
                  restaurantId: int.tryParse(authController.userId.value) ?? 0,
                  categoryId: int.parse(selectedCategory.value!.id),
                  name: nameController.text,
                  description: descriptionController.text,
                  price: double.parse(priceController.text),
                  isAvailable: true,
                  image: imageUrlController.text,
                  // 'https://rdjohns.co.uk/wp-content/uploads/2023/07/65229744_l-copy.png',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForCategory(String? categoryName) {
    switch (categoryName?.toLowerCase()) {
      case 'pizza':
        return Icons.local_pizza;
      case 'sushi':
        return Icons.ramen_dining;
      case 'burger':
        return Icons.eco;
      case 'drink':
        return Icons.fastfood;
      default:
        return Icons.restaurant;
    }
  }

  Color _getColorForCategory(String? categoryName) {
    switch (categoryName?.toLowerCase()) {
      case 'drink':
        return Colors.green;
      case 'pizza':
        return Colors.red;
      case 'burger':
        return Colors.brown;
      case 'sushi':
        return Colors.blue;
      default:
        return Colors.orange;
    }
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
                child: CustomTextField(
                  obscureText: false,
                  hintText: 'Enter your food details',
                  controller: descriptionController,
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
                child: CustomTextField(
                  obscureText: false,
                  hintText: '\$XX',
                  controller: priceController,
                ),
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
              return GestureDetector(
                onTap: () => controller.pickerImage(),
                child: controller.imageFile == null
                    ? const CustomUploadFood()
                    : Container(
                        height: 120,
                        width: 110,
                        margin: EdgeInsets.symmetric(horizontal: 6.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          image: DecorationImage(
                            image: FileImage(controller.imageFile!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
              );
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
          CustomTextField(
            obscureText: false,
            hintText: 'Enter your food',
            controller: nameController,
          ),
        ],
      ),
    );
  }

  Widget _buildImageTxtUrl() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CustomMainText(text: 'OR ENTER IMAGE URL'),
          SizedBox(height: 10.h),
          CustomTextField(
            obscureText: false,
            hintText: 'Enter your image url',
            controller: imageUrlController,
          ),
        ],
      ),
    );
  }
}
