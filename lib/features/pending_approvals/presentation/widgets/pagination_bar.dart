import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/spacing.dart';
import '../../data/models/pending_approvals_models.dart';

class PaginationBar extends StatelessWidget {
  final PaginationModel? pagination;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  const PaginationBar({
    super.key,
    required this.pagination,
    required this.onPrev,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final current = pagination?.currentPage ?? 1;
    final last = pagination?.lastPage ?? 1;

    return Row(
      children: [
        ElevatedButton(
          onPressed: current <= 1 ? null : onPrev,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blueColor,
            foregroundColor: AppColors.whiteColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: const Text('Prev'),
        ),
        horizontalSpace(12),
        Text(
          'Page $current / $last',
          style: TextStyle(
            color: AppColors.whiteColor,
            fontSize: 12.sp,
            fontWeight: FontWeight.w900,
          ),
        ),
        const Spacer(),
        ElevatedButton(
          onPressed: current >= last ? null : onNext,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blueColor,
            foregroundColor: AppColors.whiteColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: const Text('Next'),
        ),
      ],
    );
  }
}
