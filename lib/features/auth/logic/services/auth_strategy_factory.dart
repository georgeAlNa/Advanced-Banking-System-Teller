import '../../data/repos/teller_auth_repo.dart';
import 'auth_method.dart';
import 'auth_strategy.dart';
import 'otp_auth_strategy.dart';
import 'password_auth_strategy.dart';
import 'sso_auth_strategy.dart';

class AuthStrategyFactory {
  AuthStrategyFactory();

  AuthStrategy create({
    required TellerAuthRepo repo,
    required AuthMethod method,
    required String username,
    required String password,
    required String phoneOrEmail,
    required String otp,
    required String ssoProvider,
    required String ssoToken,
  }) {
    switch (method) {
      case AuthMethod.password:
        return PasswordAuthStrategy(
          repo: repo,
          username: username,
          password: password,
        );
      case AuthMethod.otp:
        return OtpAuthStrategy(
          repo: repo,
          phoneOrEmail: phoneOrEmail,
          otp: otp,
        );
      case AuthMethod.sso:
        return SsoAuthStrategy(
          repo: repo,
          provider: ssoProvider,
          ssoToken: ssoToken,
        );
    }
  }
}
