import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../../../core/utils/theme/theme_constants.dart';
import '../bloc/analysis_bloc.dart';

class AnalysisScreen extends StatelessWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AnalysisBloc()..add(GetAnalysisData()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Behavior Analysis',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.black,
        ),
        body: BlocBuilder<AnalysisBloc, AnalysisState>(
          builder: (context, state) {
            if (state is AnalysisLoading) {
              return Center(
                child: SpinKitDoubleBounce(
                  color: AppColors.primary,
                  size: 60.r,
                ),
              );
            } else if (state is AnalysisLoaded) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(20.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ElasticIn(child: _buildAISuggestionCard(state.aiInsight)),
                    SizedBox(height: 25.h),
                    FadeInUp(
                      from: 50,
                      delay: const Duration(milliseconds: 300),
                      child: _buildChartSection(
                        'Weekly Progress',
                        _buildLineChart(state.weeklyData),
                      ),
                    ),
                    SizedBox(height: 25.h),
                    FadeInUp(
                      from: 50,
                      delay: const Duration(milliseconds: 600),
                      child: _buildChartSection(
                        'Behavior Distribution',
                        _buildPieChart(state.distribution),
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }

  Widget _buildAISuggestionCard(String insight) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: AppColors.purpleGradient,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Pulse(
                infinite: true,
                child: const Icon(Icons.auto_awesome, color: AppColors.white),
              ),
              SizedBox(width: 10.w),
              Text(
                'AI Insights',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: FontSize.s18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            insight,
            style: TextStyle(
              color: AppColors.white.withOpacity(0.9),
              fontSize: FontSize.s14.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChartSection(String title, Widget chart) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: FontSize.s18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 15.h),
        Container(
          height: 220.h,
          padding: EdgeInsets.all(20.r),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(25.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: chart,
        ),
      ],
    );
  }

  Widget _buildLineChart(List<double> data) {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: data
                .asMap()
                .entries
                .map((e) => FlSpot(e.key.toDouble(), e.value))
                .toList(),
            isCurved: true,
            color: AppColors.primary,
            barWidth: 5,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withOpacity(0.3),
                  AppColors.primary.withOpacity(0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPieChart(Map<String, double> distribution) {
    final List<Color> colors = [
      AppColors.secondary,
      AppColors.primary,
      AppColors.error,
      AppColors.warning,
    ];
    int colorIndex = 0;

    return PieChart(
      PieChartData(
        sectionsSpace: 4,
        centerSpaceRadius: 40,
        sections: distribution.entries.map((e) {
          final section = PieChartSectionData(
            color: colors[colorIndex % colors.length],
            value: e.value,
            title: '${e.value.toInt()}%',
            radius: 60,
            titleStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          );
          colorIndex++;
          return section;
        }).toList(),
      ),
    );
  }
}
