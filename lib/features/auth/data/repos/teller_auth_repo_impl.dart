import 'package:advanced_banking_system_teller_web/features/auth/data/models/login_request_model.dart';

import '../../../../core/networking/error/error_handler/network_exceptions.dart';
import '../../../../core/networking/network_info.dart';
import '../datasources/teller_auth_remote_data_source.dart';
import '../models/auth_session_model.dart';
import 'teller_auth_repo.dart';

class TellerAuthRepoImpl implements TellerAuthRepo {
  final TellerAuthRemoteDataSource remote;
  final NetworkInfo networkInfo;

  TellerAuthRepoImpl({required this.remote, required this.networkInfo});

  @override
  Future<AuthSessionModel> loginWithPassword(LoginRequestModel login) async {
    final LoginRequestModel loginModel = LoginRequestModel(
      email: login.email,
      password: login.password,
    );
    if (await networkInfo.isConnected) {
      try {
        final loginResponse = await remote.loginWithPassword(loginModel);
        return loginResponse;
      } catch (e) {
        final exception = NetworkExceptions.getException(e);
        throw exception;
      }
    } else {
      throw const NetworkExceptions.noInternetConnection();
    }
  }

  @override
  Future<AuthSessionModel> loginWithOtp(String phoneOrEmail, String otp) {
    return remote.loginWithOtp(phoneOrEmail: phoneOrEmail, otp: otp);
  }

  @override
  Future<AuthSessionModel> loginWithSso(String provider, String ssoToken) {
    return remote.loginWithSso(provider: provider, ssoToken: ssoToken);
  }
}
