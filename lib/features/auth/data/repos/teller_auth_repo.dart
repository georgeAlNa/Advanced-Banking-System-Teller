import 'package:advanced_banking_system_teller_web/features/auth/data/models/login_request_model.dart';

import '../models/auth_session_model.dart';

abstract class TellerAuthRepo {
  Future<AuthSessionModel> loginWithPassword(LoginRequestModel login);
  Future<AuthSessionModel> loginWithOtp(String phoneOrEmail, String otp);
  Future<AuthSessionModel> loginWithSso(String provider, String ssoToken);
}
