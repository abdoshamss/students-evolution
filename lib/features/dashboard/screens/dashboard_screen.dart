import 'package:animate_do/animate_do.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../../../core/utils/theme/theme_constants.dart';
import '../bloc/dashboard_bloc.dart';
import '../widgets/student_card_widget.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isMenuOpen = false;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardBloc()..add(LoadStudents()),
      child: Scaffold(
        body: Stack(
          children: [
            Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: BlocBuilder<DashboardBloc, DashboardState>(
                    builder: (context, state) {
                      if (state is DashboardLoading) {
                        return Center(
                          child: SpinKitFadingCube(
                            color: AppColors.primary,
                            size: 40.r,
                          ),
                        );
                      } else if (state is DashboardLoaded) {
                        return ListView.builder(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 10.h,
                          ),
                          itemCount: state.students.length,
                          itemBuilder: (context, index) {
                            final student = state.students[index];
                            return StudentCardWidget(
                              name: student.name,
                              score: student.score,
                              status: student.status,
                            );
                          },
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ),
              ],
            ),
            if (_isMenuOpen) _buildBlurOverlay(),
            _buildFabMenu(),
          ],
        ),
      ),
    );
  }

  Widget _buildBlurOverlay() {
    return FadeIn(
      duration: const Duration(milliseconds: 200),
      child: GestureDetector(
        onTap: () => setState(() => _isMenuOpen = false),
        child: Container(color: AppColors.black.withOpacity(0.4)),
      ),
    );
  }

  Widget _buildFabMenu() {
    return Positioned(
      bottom: 20.h,
      right: 20.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_isMenuOpen) ...[
            _fabMenuItem(Icons.person_add, 'Add Student', 1),
            SizedBox(height: 15.h),
            _fabMenuItem(Icons.file_download, 'Export Report', 2),
            SizedBox(height: 15.h),
          ],
          FloatingActionButton(
            onPressed: () => setState(() => _isMenuOpen = !_isMenuOpen),
            backgroundColor: AppColors.primary,
            child: Spin(
              animate: _isMenuOpen,
              child: Icon(
                _isMenuOpen ? Icons.close : Icons.add,
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fabMenuItem(IconData icon, String label, int index) {
    return FadeInUp(
      delay: Duration(milliseconds: 100 * index),
      duration: const Duration(milliseconds: 300),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(width: 10.w),
          CircleAvatar(
            backgroundColor: AppColors.white,
            child: Icon(icon, color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: 50.h,
        left: 20.w,
        right: 20.w,
        bottom: 20.h,
      ),
      decoration: BoxDecoration(
        gradient: AppColors.purpleGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30.r),
          bottomRight: Radius.circular(30.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FadeInLeft(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'teacher_dashboard'.tr(),
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: FontSize.s24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Welcome back, Mr. Ahmed',
                      style: TextStyle(
                        color: AppColors.white.withOpacity(0.8),
                        fontSize: FontSize.s14.sp,
                      ),
                    ),
                  ],
                ),
              ),
              ZoomIn(
                child: CircleAvatar(
                  radius: 25.r,
                  backgroundColor: AppColors.white.withOpacity(0.2),
                  child: const Icon(Icons.person, color: AppColors.white),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          _buildQuickStats(),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _statItem('Total Students', '28', 1),
        _statItem('Positive', '22', 2),
        _statItem('Attention', '6', 3),
      ],
    );
  }

  Widget _statItem(String label, String value, int index) {
    return FadeInUp(
      delay: Duration(milliseconds: 200 * index),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: AppColors.white,
              fontSize: FontSize.s20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: AppColors.white.withOpacity(0.7),
              fontSize: FontSize.s12.sp,
            ),
          ),
        ],
      ),
    );
  }
}
