import '../datasources/teller_auth_remote_data_source.dart';
import '../models/auth_session_model.dart';
import 'teller_auth_repo.dart';

class TellerAuthRepoImpl implements TellerAuthRepo {
  final TellerAuthRemoteDataSource remote;

  TellerAuthRepoImpl({required this.remote});

  @override
  Future<AuthSessionModel> loginWithPassword(String username, String password) {
    return remote.loginWithPassword(username: username, password: password);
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
