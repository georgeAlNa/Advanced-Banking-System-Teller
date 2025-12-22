import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';

class WithdrawBackground extends StatelessWidget {
  const WithdrawBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.blueColor, AppColors.cardBackgroundColor],
        ),
      ),
    );
  }
}
