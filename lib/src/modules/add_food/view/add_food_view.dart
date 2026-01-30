import 'package:flutter/material.dart';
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
                  SizedBox(height: 120),
                  _buildFoodNameSession(),
                  SizedBox(height: 20),
                  _buildCategorySession(
                    category: categories,
                    selectedCategory: selectedCategory,
                    onChanged: (FoodCategory? value) {
                      selectedCategory = value;
                    },
                  ),
                  SizedBox(height: 20),
                  _buildUploadSession(),
                  SizedBox(height: 20),
                  _buildPriceSession(isPickup: isPickup),
                  SizedBox(height: 20),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: CustomMainText(text: 'INGRIDIENTS'),
                      ),
                      SizedBox(height: 10),
                      _buildIngridientBasic(),
                      SizedBox(height: 10),
                      _buildIngridientFruit(),
                    ],
                  ),
                  SizedBox(height: 20),
                  _buildDetialFoodSession(),
                  SizedBox(height: 120),
                ],
              ),
            ),
          ),
          Positioned(
            top: 50,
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
            bottom: 20,
            left: 16,
            right: 16,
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
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomMainText(text: 'DETAILS OF FOOD'),
              SizedBox(height: 10),
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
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
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomMainText(text: 'Basic'),
              Text('See all', style: TextStyle(color: Colors.deepOrange)),
            ],
          ),
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 100,
          width: double.infinity,
          child: ListView.builder(
            itemCount: 8,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10),
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 6),
                child: Column(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.primaryColor.withOpacity(0.2),
                      radius: 24,
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Image.asset(
                          'assets/icons/user (1).png',
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Salt',
                      style: TextStyle(
                        fontSize: 12,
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
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomMainText(text: 'Basic'),
              Text('See all', style: TextStyle(color: Colors.deepOrange)),
            ],
          ),
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 100,
          width: double.infinity,
          child: ListView.builder(
            itemCount: 8,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10),
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 6),
                child: Column(
                  children: [
                    CircleAvatar(
                      // ignore: deprecated_member_use
                      backgroundColor: AppColors.primaryColor.withOpacity(0.2),
                      radius: 24,
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Image.asset(
                          'assets/icons/user (1).png',
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Salt',
                      style: TextStyle(
                        fontSize: 12,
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
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomMainText(text: 'PRICE'),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: CustomTextField(obscureText: false, hintText: '\$XX'),
              ),
              SizedBox(width: 10),
              Expanded(
                child: CustomCheckbox(
                  value: isPickup,
                  label: 'Pickup',
                  onTap: () {},
                ),
              ),
              SizedBox(width: 10),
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
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomMainText(text: 'UPLOAD PHOTO/VIDEO'),
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 120,
          width: double.infinity,
          child: ListView.builder(
            itemCount: 5,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 10),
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
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CustomMainText(text: 'CATEGORY'),
          SizedBox(height: 10),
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
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CustomMainText(text: 'ITEM NAME'),
          SizedBox(height: 10),
          CustomTextField(obscureText: false, hintText: 'Enter your food'),
        ],
      ),
    );
  }
}
