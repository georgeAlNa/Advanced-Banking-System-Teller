import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/public_widgets/button_widget.dart';
import 'deposit_row_item.dart';

class DepositSuccessCard extends StatelessWidget {
  final dynamic data;
  final VoidCallback onNew;

  const DepositSuccessCard({
    super.key,
    required this.data,
    required this.onNew,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Deposit Receipt',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w900),
          ),
          verticalSpace(12),

          DepositRowItem('Reference', data.referenceNumber?.toString() ?? '-'),
          DepositRowItem('Status', data.status?.toString() ?? '-'),
          DepositRowItem(
            'Amount',
            (data.amount != null) ? '\$${data.amount.toString()}' : '-',
          ),
          DepositRowItem('Balance Before', data.balanceBefore?.toString() ?? '-'),
          DepositRowItem('Balance After', data.balanceAfter?.toString() ?? '-'),

          verticalSpace(16),

          ButtonWidget(
            title: 'New Deposit',
            onTap: onNew,
            backgroundColor: AppColors.blueColor,
            borderColor: Colors.transparent,
            textStyle: TextStyle(
              color: AppColors.whiteColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.w900,
            ),
            height: 52,
            radius: 14,
          ),
        ],
      ),
    );
  }
}
