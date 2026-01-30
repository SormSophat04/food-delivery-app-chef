import 'package:flutter/material.dart';
import 'package:food_delivery_app_chef/src/core/constants/app_colors.dart';

class CustomMainText extends StatelessWidget {
  final String text;
  const CustomMainText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppColors.blackColor,
        fontFamily: 'Sen',
      ),
    );
  }
}
