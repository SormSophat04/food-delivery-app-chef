import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/constants/app_colors.dart';

class FoodViewSkeleton extends StatelessWidget {
  const FoodViewSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: ListView.builder(
                itemCount: 5, // Number of skeleton items
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.only(
                  top: 120.h,
                  left: 16.w,
                  right: 16.w,
                  bottom: 100.h,
                ),
                itemBuilder: (context, index) {
                  return _buildSkeletonItem();
                },
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 110.h,
              color: AppColors.primaryColor,
              padding: EdgeInsets.only(top: 70),
              child: _buildSkeletonTapBar(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeletonItem() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 10.h),
      height: 102.h,
      child: Row(
        children: [
          _buildSkeletonImage(),
          SizedBox(width: 10.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSkeletonText(width: 150.w),
                  SizedBox(height: 10.h),
                  _buildSkeletonText(width: 100.w),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeletonImage() {
    return Container(
      width: 102.w,
      height: 102.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: Colors.white,
      ),
    );
  }

  Widget _buildSkeletonText({required double width}) {
    return Container(
      width: width,
      height: 20.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.r),
        color: Colors.white,
      ),
    );
  }

  Widget _buildSkeletonTapBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildSkeletonText(width: 80.w),
        _buildSkeletonText(width: 80.w),
        _buildSkeletonText(width: 80.w),
      ],
    );
  }
}
