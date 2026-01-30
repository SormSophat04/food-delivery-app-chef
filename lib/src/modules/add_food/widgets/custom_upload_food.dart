import 'package:flutter/material.dart';
import 'package:food_delivery_app_chef/src/core/constants/app_colors.dart';

class CustomUploadFood extends StatelessWidget {
  const CustomUploadFood({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 110,
      margin: EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primaryColor.withOpacity(0.2),
            radius: 24,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset(
                'assets/icons/upload.png',
                color: AppColors.primaryColor,
              ),
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Add',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.greyColor,
              fontWeight: FontWeight.bold,
              fontFamily: 'Sen',
            ),
          ),
        ],
      ),
    );
  }
}
