import 'package:flutter/material.dart';
import 'package:food_delivery_app_chef/src/core/constants/app_colors.dart';
import 'package:food_delivery_app_chef/src/modules/dashboard/view/dashboard_view.dart';
import 'package:food_delivery_app_chef/src/modules/food/view/food_view.dart';
import 'package:food_delivery_app_chef/src/modules/notification/view/notification_view.dart';
import 'package:food_delivery_app_chef/src/modules/profile/view/profile_view.dart';
import 'package:get/get.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

List<Widget> _pages = [
  DashboardView(),
  FoodView(),
  NotificationView(),
  ProfileView(),
];

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int currentIndex = 0;

  void _onTap(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _pages[currentIndex],
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 90,
              width: double.infinity,
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildItems(index: 0, img: 'assets/icons/dashboards.png'),
                  _buildItems(index: 1, img: 'assets/icons/menu.png'),
                  Container(),
                  _buildItems(index: 2, img: 'assets/icons/bell.png'),
                  _buildItems(index: 3, img: 'assets/icons/user (1).png'),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: FloatingActionButton(
          onPressed: () => Get.toNamed('/add_food'),
          backgroundColor: Colors.transparent,
          elevation: 0,
          shape: CircleBorder(
            side: BorderSide(color: AppColors.primaryColor, width: 1),
          ),
          child: Icon(Icons.add, color: AppColors.primaryColor),
        ),
      ),
      persistentFooterDecoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildItems({required int index, required String img}) {
    return GestureDetector(
      onTap: () => _onTap(index),
      child: SizedBox(
        height: 24,
        width: 24,
        child: Image.asset(
          img,
          color: currentIndex == index
              ? AppColors.primaryColor
              : AppColors.greyColor,
        ),
      ),
    );
  }
}