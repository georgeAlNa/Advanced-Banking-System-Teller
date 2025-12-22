import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/public_widgets/button_widget.dart';
import 'withdraw_row_item.dart';

class WithdrawSuccessCard extends StatelessWidget {
  final dynamic data;
  final VoidCallback onNew;

  const WithdrawSuccessCard({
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
        boxShadow: [
          BoxShadow(
            blurRadius: 26.r,
            offset: Offset(0, 12.h),
            color: Colors.black.withOpacity(0.10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Withdrawal Receipt',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w900,
              color: AppColors.textDark,
            ),
          ),
          verticalSpace(12),

          WithdrawRowItem(
            label: 'Reference',
            value: data?.referenceNumber?.toString() ?? '-',
          ),
          WithdrawRowItem(
            label: 'Status',
            value: data?.status?.toString() ?? '-',
          ),
          WithdrawRowItem(
            label: 'Amount',
            value: (data?.amount != null) ? '\$${data.amount}' : '-',
          ),
          WithdrawRowItem(
            label: 'Fee',
            value: (data?.fee != null) ? '\$${data.fee}' : '-',
          ),
          WithdrawRowItem(
            label: 'Tax',
            value: (data?.tax != null) ? '\$${data.tax}' : '-',
          ),
          WithdrawRowItem(
            label: 'Total',
            value: (data?.totalAmount != null) ? '\$${data.totalAmount}' : '-',
          ),
          WithdrawRowItem(
            label: 'Balance Before',
            value: data?.balanceBefore?.toString() ?? '-',
          ),
          WithdrawRowItem(
            label: 'Balance After',
            value: data?.balanceAfter?.toString() ?? '-',
          ),

          verticalSpace(8),

          if ((data?.account?.accountNumber?.toString() ?? '').isNotEmpty) ...[
            Divider(
              color: AppColors.whiteForTextFieldBorderColor,
              height: 18.h,
            ),
            WithdrawRowItem(
              label: 'Account',
              value: data.account.accountNumber.toString(),
            ),
            WithdrawRowItem(
              label: 'Account Name',
              value: data?.account?.name?.toString() ?? '-',
            ),
            WithdrawRowItem(
              label: 'Currency',
              value: data?.account?.currencyCode?.toString() ?? '-',
            ),
          ],

          verticalSpace(16),

          ButtonWidget(
            title: 'New Withdrawal',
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
