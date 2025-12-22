import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../data/models/dashboard_models.dart';

class AlertsList extends StatelessWidget {
  final List<DashboardAlertModel> items;
  const AlertsList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Alerts', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w900)),
          SizedBox(height: 10.h),
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => SizedBox(height: 10.h),
              itemBuilder: (_, i) {
                final a = items[i];
                final color = _severityColor(a.severity);
                return Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: color.withOpacity(0.25)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(a.title, style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.textDark)),
                      SizedBox(height: 4.h),
                      Text(a.message, style: TextStyle(color: AppColors.secondartTextColor, fontSize: 12.sp)),
                      SizedBox(height: 6.h),
                      Text(a.createdAt, style: TextStyle(color: AppColors.secondartTextColor, fontSize: 11.sp)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Color _severityColor(String s) {
    switch (s) {
      case 'severe':
        return AppColors.redColor;
      case 'medium':
        return AppColors.mediumDensityColor;
      default:
        return AppColors.lowAlertColor;
    }
  }
}
