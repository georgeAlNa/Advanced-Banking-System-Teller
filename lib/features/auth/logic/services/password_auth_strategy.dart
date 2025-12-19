import '../../data/models/auth_session_model.dart';
import '../../data/models/login_request_model.dart';
import '../../data/repos/teller_auth_repo.dart';
import 'auth_strategy.dart';

class PasswordAuthStrategy implements AuthStrategy {
  final TellerAuthRepo repo;
  final String email;
  final String password;

  PasswordAuthStrategy({
    required this.repo,
    required this.email,
    required this.password,
  });

  @override
  Future<AuthSessionModel> login() {
    final body = LoginRequestModel(email: email, password: password);
    return repo.loginWithPassword(body);
  }
}
