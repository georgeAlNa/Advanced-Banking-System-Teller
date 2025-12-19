import '../models/auth_session_model.dart';

abstract class TellerAuthRepo {
  Future<AuthSessionModel> loginWithPassword(String username, String password);
  Future<AuthSessionModel> loginWithOtp(String phoneOrEmail, String otp);
  Future<AuthSessionModel> loginWithSso(String provider, String ssoToken);
}
