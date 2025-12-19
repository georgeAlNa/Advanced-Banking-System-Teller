import '../../data/models/auth_session_model.dart';
import '../../data/repos/teller_auth_repo.dart';
import 'auth_strategy.dart';

class PasswordAuthStrategy implements AuthStrategy {
  final TellerAuthRepo repo;
  final String username;
  final String password;

  PasswordAuthStrategy({
    required this.repo,
    required this.username,
    required this.password,
  });

  @override
  Future<AuthSessionModel> login() {
    return repo.loginWithPassword(username, password);
  }
}
