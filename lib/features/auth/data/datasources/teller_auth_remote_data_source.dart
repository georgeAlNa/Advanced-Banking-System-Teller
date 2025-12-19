import 'package:advanced_banking_system_teller_web/core/networking/app_link_url.dart';
import 'package:advanced_banking_system_teller_web/features/auth/data/models/login_request_model.dart';
import 'package:advanced_banking_system_teller_web/features/auth/data/models/login_response_model.dart';
import 'package:dio/dio.dart';

import '../../../../core/constants/shared_pref_keys.dart';
import '../../../../core/helpers/app_shared_preferences.dart';
import '../../../../core/networking/api_services_impl.dart';
import '../../../../core/networking/error/error_handler/network_exceptions.dart';
import '../models/auth_session_model.dart';
import '../models/user_role.dart';

abstract class TellerAuthRemoteDataSource {
  Future<AuthSessionModel> loginWithPassword(LoginRequestModel login);

  Future<AuthSessionModel> loginWithOtp({
    required String phoneOrEmail,
    required String otp,
  });

  Future<AuthSessionModel> loginWithSso({
    required String provider,
    required String ssoToken,
  });
}

class TellerAuthRemoteDataSourceImp implements TellerAuthRemoteDataSource {
  final ApiServicesImpl apiServicesImpl;

  TellerAuthRemoteDataSourceImp({required this.apiServicesImpl});

  @override
  Future<AuthSessionModel> loginWithPassword(LoginRequestModel login) async {
    try {
      final result = await apiServicesImpl.post(
        AppLinkUrl.login,
        body: {"email": login.email, "password": login.password},
      );

      final response = LoginResponseModel.fromJson(result);

      final token = response.data.token;
      final sharedPref = AppSharedPreferences();
      sharedPref.setString(AppSharedPrefKeys.token, token);

      return AuthSessionModel(
        accessToken: response.data.token,
        role: response.data.user.role ?? UserRole.teller,
        displayName: response.data.user.name ?? "Teller",
      );
    } on DioException catch (e) {
      throw NetworkExceptions.getException(e);
    } catch (e) {
      throw NetworkExceptions.getException(e);
    }
  }

  @override
  Future<AuthSessionModel> loginWithOtp({
    required String phoneOrEmail,
    required String otp,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (phoneOrEmail.trim().isEmpty) {
      throw Exception('Please enter phone/email');
    }
    if (otp.trim().length != 6) {
      throw Exception('OTP must be 6 digits');
    }

    return const AuthSessionModel(
      accessToken: 'mock-token-otp',
      role: UserRole.teller,
      displayName: 'Teller OTP',
    );
  }

  @override
  Future<AuthSessionModel> loginWithSso({
    required String provider,
    required String ssoToken,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (provider.trim().isEmpty) {
      throw Exception('SSO provider is required');
    }
    if (ssoToken.trim().isEmpty) {
      throw Exception('SSO token is missing');
    }

    return AuthSessionModel(
      accessToken: 'mock-token-sso-$provider',
      role: UserRole.teller,
      displayName: 'Teller SSO ($provider)',
    );
  }
}
