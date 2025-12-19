import '../../data/models/auth_session_model.dart';
import '../../data/repos/teller_auth_repo.dart';
import 'auth_strategy.dart';

class SsoAuthStrategy implements AuthStrategy {
  final TellerAuthRepo repo;
  final String provider; // google/microsoft
  final String ssoToken;

  SsoAuthStrategy({
    required this.repo,
    required this.provider,
    required this.ssoToken,
  });

  @override
  Future<AuthSessionModel> login() {
    return repo.loginWithSso(provider, ssoToken);
  }
}
