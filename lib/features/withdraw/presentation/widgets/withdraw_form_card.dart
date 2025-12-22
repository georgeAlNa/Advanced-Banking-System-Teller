import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/public_widgets/button_widget.dart';
import '../../../../core/public_widgets/text_field_widget.dart';
import '../../logic/cubit/teller_withdraw_cubit.dart';

class WithdrawFormCard extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController accountCtrl;
  final TextEditingController amountCtrl;
  final TextEditingController descCtrl;
  final VoidCallback onSubmit;

  const WithdrawFormCard({
    super.key,
    required this.formKey,
    required this.accountCtrl,
    required this.amountCtrl,
    required this.descCtrl,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TellerWithdrawCubit, TellerWithdrawState>(
      builder: (context, state) {
        final cubit = context.read<TellerWithdrawCubit>();

        final view = state.maybeWhen(
          ready: (acc, amt, verified, desc, can) => (verified, can, false),
          submitting: (_, __, verified, ___) => (verified, false, true),
          error: (_, __, ___, verified, ____, can) => (verified, can, false),
          orElse: () => (false, false, false),
        );

        final verified = view.$1;
        final canSubmit = view.$2;
        final loading = view.$3;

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
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Teller Withdrawal',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textDark,
                  ),
                ),
                verticalSpace(6),
                Text(
                  'Enter account number and amount to process withdrawal.',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.secondartTextColor,
                  ),
                ),
                verticalSpace(16),

                TextFieldWidget(
                  controller: accountCtrl,
                  hintText: 'ACC91642420',
                  labelText: 'Account Number',
                  obscureText: false,
                  height: 56,
                ),
                verticalSpace(12),

                TextFieldWidget(
                  controller: amountCtrl,
                  hintText: '200.0',
                  labelText: 'Amount',
                  obscureText: false,
                  keyboardType: TextInputType.number,
                  height: 56,
                ),
                verticalSpace(10),

                _VerifiedCheck(
                  value: verified,
                  enabled: !loading,
                  onChanged: cubit.setCustomerIdVerified,
                ),

                verticalSpace(12),

                TextFieldWidget(
                  controller: descCtrl,
                  hintText: 'Teller withdrawal',
                  labelText: 'Description (optional)',
                  obscureText: false,
                  maxLines: 2,
                  height: 90,
                ),

                verticalSpace(18),

                ButtonWidget(
                  title: loading ? 'Processing...' : 'Submit Withdrawal',
                  onTap: loading ? () {} : onSubmit,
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
          ),
        );
      },
    );
  }
}

class _VerifiedCheck extends StatelessWidget {
  final bool value;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  const _VerifiedCheck({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: enabled ? () => onChanged(!value) : null,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: AppColors.backgroundForTextField,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.whiteForTextFieldBorderColor),
        ),
        child: Row(
          children: [
            Checkbox(
              value: value,
              onChanged: enabled ? (v) => onChanged(v ?? false) : null,
              activeColor: AppColors.blueColor,
            ),
            Expanded(
              child: Text(
                'Customer ID Verified',
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
