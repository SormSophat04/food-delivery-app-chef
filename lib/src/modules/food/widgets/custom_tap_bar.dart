import 'package:flutter/material.dart';
import 'package:food_delivery_app_chef/src/core/constants/app_colors.dart';
import 'package:food_delivery_app_chef/src/modules/food/controller/category_controller.dart';
import 'package:food_delivery_app_chef/src/modules/food/controller/food_controller.dart';
import 'package:get/get.dart';

class CustomTapBar extends StatelessWidget {
  const CustomTapBar({super.key});

  @override
  Widget build(BuildContext context) {
    final foodController = Get.find<FoodController>();
    final categoryController = Get.find<CategoryController>();
    return Obx(() {
      if (categoryController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      if (categoryController.categoryList.isEmpty) {
        return const Center(child: Text('No categories found'));
      }
      return ListView.builder(
        itemCount: categoryController.categoryList.length,
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          return Obx(
            () => GestureDetector(
              onTap: () => foodController.updateSelectedCategory(
                categoryController.categoryList[index].id!,
              ),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10, right: 10),
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color:
                      foodController.selectedCategory.value ==
                          categoryController.categoryList[index].id
                      ? Colors.white
                      : Colors.transparent,
                ),
                child: Center(
                  child: Text(
                    categoryController.categoryList[index].name.toString(),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color:
                          foodController.selectedCategory.value ==
                              categoryController.categoryList[index].id
                          ? AppColors.primaryColor.withOpacity(0.8)
                          : Colors.white,
                      fontFamily: 'Sen',
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      );
    });
  }
}
