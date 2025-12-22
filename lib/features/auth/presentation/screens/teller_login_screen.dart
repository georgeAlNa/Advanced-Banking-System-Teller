import 'package:advanced_banking_system_teller_web/core/constants/text_styles.dart';
import 'package:advanced_banking_system_teller_web/core/helpers/extentions.dart';
import 'package:advanced_banking_system_teller_web/core/helpers/spacing.dart';
import 'package:advanced_banking_system_teller_web/core/public_widgets/button_widget.dart';
import 'package:advanced_banking_system_teller_web/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/input_validation_type.dart';
import '../../../../core/public_widgets/snack_bar_widget.dart';
import '../../../../core/public_widgets/text_field_widget.dart';
import '../../logic/cubit/teller_auth_cubit.dart';
import '../../logic/services/auth_method.dart';
import '../widgets/method_tabs.dart';
import '../widgets/sso_provider.dart';

class TellerLoginScreen extends StatelessWidget {
  const TellerLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TellerAuthCubit, TellerAuthState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (session) {
            showAppSnackBar(
              context,
              'Welcome ${session.displayName} (${session.role.name})',
            );
            context.pushNamedAndRemoveUntil(
              Routes.dashBoardScreen,
              predicate: (predicate) => false,
            );
          },
          error: (msg) {
            showAppSnackBar(context, msg);
          },
        );
      },
      builder: (context, state) {
        final cubit = context.read<TellerAuthCubit>();
        final isLoading = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        final ready = state.maybeWhen(
          ready:
              (
                method,
                username,
                password,
                phoneOrEmail,
                otp,
                ssoProvider,
                ssoToken,
              ) {
                return (
                  method,
                  username,
                  password,
                  phoneOrEmail,
                  otp,
                  ssoProvider,
                );
              },
          orElse: () => (AuthMethod.password, '', '', '', '', 'google'),
        );

        final method = ready.$1;

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.blueColor,
                      AppColors.cardBackgroundColor,
                    ],
                  ),
                ),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 980.w),
                  child: Padding(
                    padding: EdgeInsets.all(24.r),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: double.infinity,
                          width: 500.w,
                          child: Container(
                            padding: EdgeInsets.all(24.r),
                            decoration: BoxDecoration(
                              color: AppColors.blueColor,
                              borderRadius: BorderRadius.circular(18.r),
                            ),
                            child: Form(
                              key: cubit.formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Teller Portal',
                                    style: TextStyle(
                                      color: AppColors.whiteColor,
                                      fontSize: 28.sp,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  verticalSpace(10),
                                  Text(
                                    'Secure access to branch operations.',
                                    style: TextStyle(
                                      color: AppColors.whiteColor.withOpacity(
                                        0.9,
                                      ),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  verticalSpace(100),

                                  Container(
                                    padding: EdgeInsets.all(22.r),
                                    decoration: BoxDecoration(
                                      color: AppColors.whiteColor,
                                      borderRadius: BorderRadius.circular(18.r),
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 20.r,
                                          offset: Offset(0, 10.h),
                                          color: Colors.black.withOpacity(0.06),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Sign in',
                                          style: TextStyle(
                                            color: AppColors.textDark,
                                            fontSize: 20.sp,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                        verticalSpace(14),

                                        MethodTabs(
                                          selected: method,
                                          onSelected: cubit.changeMethod,
                                        ),

                                        verticalSpace(16),

                                        if (method == AuthMethod.password) ...[
                                          TextFieldWidget(
                                            controller: cubit.emailController,
                                            hintText:
                                                'runte.makayla@example.com',
                                            labelText: 'Email',
                                            obscureText: false,
                                            keyboardType:
                                                TextInputType.emailAddress,
                                            validationType:
                                                InputValidationType.email,
                                          ),
                                          verticalSpace(12),
                                          TextFieldWidget(
                                            controller:
                                                cubit.passwordController,
                                            hintText: '••••••',
                                            labelText: 'Password',
                                            obscureText: true,
                                            // validationType:
                                            //     InputValidationType.password,
                                          ),
                                        ],

                                        if (method == AuthMethod.otp) ...[
                                          TextFieldWidget(
                                            controller:
                                                cubit.phoneOrEmailController,
                                            hintText:
                                                '+9665xxxx / user@mail.com',
                                            labelText: 'Phone / Email',
                                            obscureText: false,
                                            keyboardType:
                                                TextInputType.emailAddress,
                                            validationType: InputValidationType
                                                .emailOrPhone,
                                          ),
                                          verticalSpace(12),
                                          TextFieldWidget(
                                            controller: cubit.otpController,
                                            hintText: '6 digits',
                                            labelText: 'OTP',
                                            obscureText: false,
                                            keyboardType: TextInputType.number,
                                            validationType:
                                                InputValidationType.number,
                                          ),
                                        ],

                                        if (method == AuthMethod.sso) ...[
                                          SsoProvider(
                                            enabled: !isLoading,
                                            onChanged: cubit.setSsoProvider,
                                          ),
                                          verticalSpace(12),
                                          Text(
                                            'SSO token is mocked for now.',
                                            style: TextStyle(
                                              color:
                                                  AppColors.secondartTextColor,
                                              fontSize: 12.sp,
                                            ),
                                          ),
                                        ],

                                        verticalSpace(18),
                                        SizedBox(
                                          height: 44.h,
                                          child: ButtonWidget(
                                            title: 'Login',
                                            isLoading: isLoading,
                                            onTap: () {
                                              final valid =
                                                  cubit.formKey.currentState
                                                      ?.validate() ??
                                                  false;
                                              if (valid) cubit.login();
                                            },
                                            textStyle:
                                                AppTextStyles.font12WhiteBold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
