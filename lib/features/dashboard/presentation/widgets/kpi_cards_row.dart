import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../data/models/dashboard_models.dart';

class KpiCardsRow extends StatelessWidget {
  final DashboardKpisModel kpis;

  const KpiCardsRow({super.key, required this.kpis});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, c) {
        final wide = c.maxWidth >= 900;
        final children = [
          _KpiCard(title: 'Today Transactions', value: '${kpis.todayTransactions}', icon: Icons.receipt_long),
          _KpiCard(title: 'Total Deposits', value: '\$${kpis.totalDeposits.toStringAsFixed(2)}', icon: Icons.south_west),
          _KpiCard(title: 'Total Withdrawals', value: '\$${kpis.totalWithdrawals.toStringAsFixed(2)}', icon: Icons.north_east),
        ];

        return wide
            ? Row(children: children.map((e) => Expanded(child: Padding(padding: EdgeInsets.only(right: 12.w), child: e))).toList()..removeLast())
            : Column(children: children.map((e) => Padding(padding: EdgeInsets.only(bottom: 12.h), child: e)).toList());
      },
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _KpiCard({required this.title, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [BoxShadow(blurRadius: 22.r, offset: Offset(0, 10.h), color: Colors.black.withOpacity(0.08))],
      ),
      child: Row(
        children: [
          Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              color: AppColors.blueColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: AppColors.blueColor),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: AppColors.secondartTextColor, fontSize: 12.sp)),
                SizedBox(height: 6.h),
                Text(value, style: TextStyle(color: AppColors.textDark, fontSize: 18.sp, fontWeight: FontWeight.w900)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
