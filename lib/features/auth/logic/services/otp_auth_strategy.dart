import '../../data/models/auth_session_model.dart';
import '../../data/repos/teller_auth_repo.dart';
import 'auth_strategy.dart';

class OtpAuthStrategy implements AuthStrategy {
  final TellerAuthRepo repo;
  final String phoneOrEmail;
  final String otp;

  OtpAuthStrategy({
    required this.repo,
    required this.phoneOrEmail,
    required this.otp,
  });

  @override
  Future<AuthSessionModel> login() {
    return repo.loginWithOtp(phoneOrEmail, otp);
  }
}
