import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/utils/theme/theme_constants.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Top Students',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildPodium(),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              itemCount: 10,
              itemBuilder: (context, index) {
                return FadeInRight(
                  delay: Duration(milliseconds: 100 * index),
                  child: _buildRankItem(index + 4),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodium() {
    return Container(
      height: 220.h,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _podiumItem('Sara', '2nd', 120.h, AppColors.silver),
          _podiumItem('Ali', '1st', 150.h, AppColors.gold),
          _podiumItem('Omar', '3rd', 100.h, AppColors.bronze),
        ],
      ),
    );
  }

  Widget _podiumItem(String name, String rank, double height, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ZoomIn(
          child: CircleAvatar(
            radius: 30.r,
            backgroundColor: AppColors.background,
            child: const Icon(Icons.person, color: AppColors.gray),
          ),
        ),
        SizedBox(height: 5.h),
        Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        FadeInUp(
          duration: const Duration(seconds: 1),
          child: Container(
            width: 60.w,
            height: height,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.vertical(top: Radius.circular(10.r)),
              border: Border.all(color: color, width: 2),
            ),
            child: Center(
              child: Text(
                rank,
                style: TextStyle(fontWeight: FontWeight.bold, color: color),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRankItem(int rank) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(15.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Text('#$rank', style: const TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(width: 15.w),
          CircleAvatar(radius: 20.r, backgroundColor: AppColors.background),
          SizedBox(width: 15.w),
          const Text('Student Name'),
          const Spacer(),
          const Text(
            '950 XP',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
