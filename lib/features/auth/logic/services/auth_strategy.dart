import '../../data/models/auth_session_model.dart';

abstract class AuthStrategy {
  Future<AuthSessionModel> login();
}
