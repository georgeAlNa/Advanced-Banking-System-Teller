import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../data/models/dashboard_models.dart';

class RecentActivityTable extends StatelessWidget {
  final List<DashboardActivityModel> items;
  const RecentActivityTable({super.key, required this.items});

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
          Text(
            'Recent Activity',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w900),
          ),
          SizedBox(height: 10.h),
          Expanded(
            child: SingleChildScrollView(
              child: DataTable(
                headingRowHeight: 34.h,
                dataRowMinHeight: 44.h,
                dataRowMaxHeight: 56.h,
                columns: const [
                  DataColumn(label: Text('Type')),
                  DataColumn(label: Text('Amount')),
                  DataColumn(label: Text('Actor')),
                  DataColumn(label: Text('Time')),
                ],
                rows: items.map((e) {
                  return DataRow(
                    cells: [
                      DataCell(Text(e.type)),
                      DataCell(Text('\$${e.amount.toStringAsFixed(2)}')),
                      DataCell(Text(e.actor)),
                      DataCell(Text(e.createdAt)),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
