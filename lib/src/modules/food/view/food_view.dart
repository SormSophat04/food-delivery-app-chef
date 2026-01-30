import 'package:flutter/material.dart';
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
                padding: const EdgeInsets.only(
                  top: 120,
                  left: 16,
                  right: 16,
                  bottom: 100,
                ),
                itemBuilder: (context, index) {
                  return Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 10),
                    height: 102,
                    child: Row(
                      children: [
                        _buildFoodImage(index, controller),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Column(
                              children: [
                                _buildName(index, controller),
                                const SizedBox(height: 10),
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
            child: Container(height: 110, color: AppColors.primaryColor),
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
          height: 25,
          padding: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppColors.primaryColor.withOpacity(0.2),
          ),
          child: Center(
            child: Text(
              'Breakfast',
              style: TextStyle(
                fontSize: 15,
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
            fontSize: 18,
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
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.blackColor,
            fontFamily: 'Sen',
          ),
        ),
        Image.asset('assets/icons/menu.png', width: 20, height: 20),
      ],
    );
  }

  Widget _buildFoodImage(int index, AddFoodController controller) {
    return Container(
      width: 102,
      height: 102,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(
          image: NetworkImage(controller.addFoodList[index].image.toString()),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
