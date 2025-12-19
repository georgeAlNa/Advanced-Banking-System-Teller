import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/spacing.dart';
import '../../logic/services/auth_method.dart';
import 'tab_pill.dart';

class MethodTabs extends StatelessWidget {
  final AuthMethod selected;
  final ValueChanged<AuthMethod> onSelected;

  const MethodTabs({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6.r),
      decoration: BoxDecoration(
        color: AppColors.whiteForTextFieldBorderColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          TabPill(
            label: 'Password',
            active: selected == AuthMethod.password,
            onTap: () => onSelected(AuthMethod.password),
          ),
          horizontalSpace(8),
          TabPill(
            label: 'OTP',
            active: selected == AuthMethod.otp,
            onTap: () => onSelected(AuthMethod.otp),
          ),
          horizontalSpace(8),
          TabPill(
            label: 'SSO',
            active: selected == AuthMethod.sso,
            onTap: () => onSelected(AuthMethod.sso),
          ),
        ],
      ),
    );
  }
}
