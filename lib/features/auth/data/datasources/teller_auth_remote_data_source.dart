import '../models/auth_session_model.dart';
import '../models/user_role.dart';

abstract class TellerAuthRemoteDataSource {
  Future<AuthSessionModel> loginWithPassword({
    required String username,
    required String password,
  });

  Future<AuthSessionModel> loginWithOtp({
    required String phoneOrEmail,
    required String otp,
  });

  Future<AuthSessionModel> loginWithSso({
    required String provider, // "google" / "microsoft"
    required String ssoToken,
  });
}

/// MOCK DS (استبدله لاحقًا بـ API حقيقي)
class TellerAuthRemoteDataSourceMock implements TellerAuthRemoteDataSource {
  @override
  Future<AuthSessionModel> loginWithPassword({
    required String username,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (username.trim().isEmpty || password.trim().isEmpty) {
      throw Exception('Please enter username and password');
    }

    if (password.length < 4) {
      throw Exception('Invalid password');
    }

    return const AuthSessionModel(
      accessToken: 'mock-token-password',
      role: UserRole.teller,
      displayName: 'Teller User',
    );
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
