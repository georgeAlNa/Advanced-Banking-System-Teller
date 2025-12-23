import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';

class ApproveRowItem extends StatelessWidget {
  final String k;
  final String v;

  const ApproveRowItem({super.key, required this.k, required this.v});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          SizedBox(
            width: 170.w,
            child: Text(
              k,
              style: TextStyle(
                color: AppColors.secondartTextColor,
                fontSize: 12.sp,
              ),
            ),
          ),
          Expanded(
            child: Text(
              v,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 12.sp,
                color: AppColors.textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
