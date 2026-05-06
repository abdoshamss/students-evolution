import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import '../../../core/utils/theme/theme_constants.dart';

class StudentCardWidget extends StatefulWidget {
  final String name;
  final int score;
  final String status;

  const StudentCardWidget({
    super.key,
    required this.name,
    required this.score,
    required this.status,
  });

  @override
  State<StudentCardWidget> createState() => _StudentCardWidgetState();
}

class _StudentCardWidgetState extends State<StudentCardWidget> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    bool isAttention = widget.status == 'Needs Attention';

    return ZoomIn(
      duration: const Duration(milliseconds: 500),
      child: Container(
        margin: EdgeInsets.only(bottom: 15.h),
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            _buildAvatar(isAttention),
            SizedBox(width: 15.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.name,
                    style: TextStyle(
                      fontSize: FontSize.s16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Score: ${widget.score} XP',
                    style: TextStyle(
                      fontSize: FontSize.s12.sp,
                      color: AppColors.gray,
                    ),
                  ),
                ],
              ),
            ),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(bool isAttention) {
    return Hero(
      tag: 'student_avatar_${widget.name}',
      child: Stack(
        children: [
          CircleAvatar(
            radius: 30.r,
            backgroundColor: AppColors.background,
            child: Icon(Icons.person, size: 30.r, color: AppColors.gray),
          ),
          if (isAttention)
            Positioned(
              right: 0,
              bottom: 0,
              child: Flash(
                infinite: true,
                duration: const Duration(seconds: 2),
                child: Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.warning_amber_rounded,
                    size: 12.r,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        _animatedIconButton(
          Icons.add_circle_rounded,
          AppColors.secondary,
          'positive'.tr(),
        ),
        SizedBox(width: 10.w),
        _animatedIconButton(
          Icons.remove_circle_rounded,
          AppColors.error,
          'needs_attention'.tr(),
        ),
      ],
    );
  }

  Widget _animatedIconButton(IconData icon, Color color, String tooltip) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTap: () {
        // Handle Action
      },
      child: Bounce(
        duration: const Duration(milliseconds: 200),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32.r),
            Text(
              tooltip.split(' ').first,
              style: TextStyle(
                fontSize: 10.sp,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
