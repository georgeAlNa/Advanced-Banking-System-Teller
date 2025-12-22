import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';

class DashboardQuickActions extends StatelessWidget {
  final VoidCallback onDeposit;
  final VoidCallback onWithdraw;

  const DashboardQuickActions({
    super.key,
    required this.onDeposit,
    required this.onWithdraw,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10.w,
      runSpacing: 10.h,
      children: [
        _QuickActionBtn(
          icon: Icons.add_circle_outline,
          label: 'Deposit',
          onTap: onDeposit,
        ),
        _QuickActionBtn(
          icon: Icons.remove_circle_outline,
          label: 'Withdraw',
          onTap: onWithdraw,
        ),
        _QuickActionBtn(
          icon: Icons.swap_horiz,
          label: 'Transfer',
          onTap: () {
            // TODO: Routes.tellerTransfers
          },
        ),
      ],
    );
  }
}

class _QuickActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionBtn({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: AppColors.whiteColor),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.whiteColor,
        side: BorderSide(color: AppColors.whiteColor.withOpacity(0.35)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      ),
    );
  }
}
