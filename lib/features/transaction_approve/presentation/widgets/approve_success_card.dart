import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/public_widgets/button_widget.dart';
import '../../data/models/transaction_approve_models.dart';
import 'approve_row_item.dart';

class ApproveSuccessCard extends StatelessWidget {
  final ApprovedTransactionModel data;
  final VoidCallback onNew;

  const ApproveSuccessCard({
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
            'Transaction Receipt',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w900),
          ),
          verticalSpace(12),

          ApproveRowItem(k: 'Reference', v: data.referenceNumber ?? '-'),
          ApproveRowItem(k: 'Type', v: data.type ?? '-'),
          ApproveRowItem(k: 'Status', v: data.status ?? '-'),
          ApproveRowItem(k: 'Amount', v: data.amount?.toString() ?? '-'),
          ApproveRowItem(k: 'Fee', v: data.fee?.toString() ?? '-'),
          ApproveRowItem(k: 'Tax', v: data.tax?.toString() ?? '-'),
          ApproveRowItem(k: 'Total', v: data.totalAmount?.toString() ?? '-'),
          ApproveRowItem(
            k: 'Balance Before',
            v: data.balanceBefore?.toString() ?? '-',
          ),
          ApproveRowItem(
            k: 'Balance After',
            v: data.balanceAfter?.toString() ?? '-',
          ),
          ApproveRowItem(k: 'Beneficiary', v: data.beneficiaryName ?? '-'),
          ApproveRowItem(
            k: 'Beneficiary Account',
            v: data.beneficiaryAccount ?? '-',
          ),

          verticalSpace(16),

          ButtonWidget(
            title: 'Approve Another',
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
