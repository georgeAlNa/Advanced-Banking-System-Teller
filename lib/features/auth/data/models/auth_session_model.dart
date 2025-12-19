import 'user_role.dart';

class AuthSessionModel {
  final String accessToken;
  final UserRole role;
  final String displayName;

  const AuthSessionModel({
    required this.accessToken,
    required this.role,
    required this.displayName,
  });
}
