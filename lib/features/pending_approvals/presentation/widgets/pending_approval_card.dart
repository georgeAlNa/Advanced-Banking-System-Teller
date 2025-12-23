import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/spacing.dart';
import '../../data/models/pending_approvals_models.dart';

class PendingApprovalCard extends StatelessWidget {
  final PendingApprovalItemModel item;

  const PendingApprovalCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final status = item.status ?? 'pending_approval';
    final amount = item.totalAmount ?? item.amount ?? 0;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            blurRadius: 20.r,
            offset: Offset(0, 10.h),
            color: Colors.black.withOpacity(0.10),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (_, c) {
          final wide = c.maxWidth >= 720;
          return wide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _Left(item: item, amount: amount, status: status),
                    ),
                    horizontalSpace(14),
                    Expanded(child: _Right(item: item)),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Left(item: item, amount: amount, status: status),
                    verticalSpace(12),
                    _Right(item: item),
                  ],
                );
        },
      ),
    );
  }
}

class _Left extends StatelessWidget {
  final PendingApprovalItemModel item;
  final num amount;
  final String status;

  const _Left({required this.item, required this.amount, required this.status});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _StatusPill(text: status),
            const Spacer(),
            Text(
              '\$${amount.toString()}',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w900,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
        verticalSpace(10),
        Text(
          item.referenceNumber ?? '-',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w900,
            color: AppColors.textDark,
          ),
        ),
        verticalSpace(6),
        Text(
          '${item.type ?? '-'} • ${item.category ?? '-'}',
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.secondartTextColor,
            fontWeight: FontWeight.w700,
          ),
        ),
        verticalSpace(10),
        Text(
          item.description ?? '-',
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textDark.withOpacity(0.85),
          ),
        ),
      ],
    );
  }
}

class _Right extends StatelessWidget {
  final PendingApprovalItemModel item;
  const _Right({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _kv('From', item.account?.accountNumber ?? '-'),
        _kv(
          'To',
          item.destinationAccount?.accountNumber ??
              (item.beneficiaryAccount ?? '-'),
        ),
        _kv('Beneficiary', item.beneficiaryName ?? '-'),
        _kv('Risk Score', item.riskScore?.toString() ?? '-'),
      ],
    );
  }

  Widget _kv(String k, String v) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          SizedBox(
            width: 120.w,
            child: Text(
              k,
              style: TextStyle(
                color: AppColors.secondartTextColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            child: Text(
              v,
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 12.sp,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String text;
  const _StatusPill({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.lowAlertBgColor,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.blueColor,
          fontSize: 11.sp,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
