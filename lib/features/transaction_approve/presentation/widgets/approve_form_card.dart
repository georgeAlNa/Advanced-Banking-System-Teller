import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/public_widgets/button_widget.dart';
import '../../../../core/public_widgets/text_field_widget.dart';
import '../../logic/cubit/transaction_approve_cubit.dart';

class ApproveFormCard extends StatelessWidget {
  final TextEditingController controller;
  final TransactionApproveState state;
  final VoidCallback onSubmit;

  const ApproveFormCard({
    super.key,
    required this.controller,
    required this.state,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final tuple = state.maybeWhen(
      ready: (txt, can) => (can, false),
      submitting: (_) => (false, true),
      error: (_, __) => (false, false),
      orElse: () => (false, false),
    );

    final canSubmit = tuple.$1;
    final loading = tuple.$2;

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
            'Approve Transaction',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w900,
              color: AppColors.textDark,
            ),
          ),
          verticalSpace(6),
          Text(
            'Enter transaction id to approve it.',
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.secondartTextColor,
            ),
          ),
          verticalSpace(16),

          TextFieldWidget(
            controller: controller,
            hintText: '6',
            labelText: 'Transaction ID',
            obscureText: false,
            keyboardType: TextInputType.number,
            height: 56,
          ),

          verticalSpace(18),

          ButtonWidget(
            title: loading ? 'Approving...' : 'Approve',
            onTap: loading ? () {} : (canSubmit ? onSubmit : () {}),
            backgroundColor: canSubmit
                ? AppColors.blueColor
                : AppColors.disabledFeatureColor,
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
