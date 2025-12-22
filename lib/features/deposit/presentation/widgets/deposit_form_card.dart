import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/public_widgets/button_widget.dart';
import '../../../../core/public_widgets/text_field_widget.dart';
import '../../logic/cubit/teller_deposit_cubit.dart';

class DepositFormCard extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController accountCtrl;
  final TextEditingController amountCtrl;
  final TextEditingController descCtrl;
  final VoidCallback onSubmit;

  const DepositFormCard({
    super.key,
    required this.formKey,
    required this.accountCtrl,
    required this.amountCtrl,
    required this.descCtrl,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TellerDepositCubit, TellerDepositState>(
      builder: (context, state) {
        final cubit = context.read<TellerDepositCubit>();

        final view = state.maybeWhen(
          ready: (acc, amt, pm, desc, can) => (pm, can, false),
          submitting: (_, __, pm, ___) => (pm, false, true),
          error: (_, __, ___, pm, ____, can) => (pm, can, false),
          orElse: () => ('cash', false, false),
        );

        final payment = view.$1;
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
                  'Teller Deposit',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textDark,
                  ),
                ),
                verticalSpace(6),
                Text(
                  'Enter account number and amount to process deposit.',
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
                verticalSpace(12),

                _PaymentDropdown(
                  value: payment,
                  enabled: !loading,
                  onChanged: (v) => cubit.setPaymentMethod(v),
                ),
                verticalSpace(12),

                TextFieldWidget(
                  controller: descCtrl,
                  hintText: 'Teller deposit',
                  labelText: 'Description (optional)',
                  obscureText: false,
                  maxLines: 2,
                  height: 90,
                ),

                verticalSpace(18),

                ButtonWidget(
                  title: loading ? 'Processing...' : 'Submit Deposit',
                  onTap: loading
                      ? () {}
                      : () {
                          // لو بدك لاحقاً تضيف validators، خليه هنا:
                          // if(formKey.currentState!.validate()) onSubmit();
                          onSubmit();
                        },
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

class _PaymentDropdown extends StatelessWidget {
  final String value;
  final bool enabled;
  final ValueChanged<String> onChanged;

  const _PaymentDropdown({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      items: const [
        DropdownMenuItem(value: 'cash', child: Text('Cash')),
        DropdownMenuItem(value: 'card', child: Text('Card')),
        DropdownMenuItem(value: 'transfer', child: Text('Transfer')),
      ],
      onChanged: enabled ? (v) => onChanged(v ?? 'cash') : null,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.whiteColor,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.whiteForTextFieldBorderColor,
            width: 1.w,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(16)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primaryColor, width: 2.w),
          borderRadius: const BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }
}
