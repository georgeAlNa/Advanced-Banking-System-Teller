import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:advanced_banking_system_teller_web/features/auth/data/models/login_request_model.dart';
import 'package:advanced_banking_system_teller_web/features/auth/data/models/auth_session_model.dart';
import 'package:advanced_banking_system_teller_web/features/auth/data/models/user_role.dart';
import 'package:advanced_banking_system_teller_web/features/auth/data/repos/teller_auth_repo.dart';
import 'package:advanced_banking_system_teller_web/features/auth/logic/services/password_auth_strategy.dart';

class _MockRepo extends Mock implements TellerAuthRepo {}

void main() {
  setUpAll(() {
    registerFallbackValue(LoginRequestModel(email: '', password: ''));
  });

  test('PasswordAuthStrategy calls repo.loginWithPassword with LoginRequestModel', () async {
    final repo = _MockRepo();

    const session = AuthSessionModel(
      accessToken: 'token',
      role: UserRole.teller,
      displayName: 'Teller',
    );

    when(() => repo.loginWithPassword(any())).thenAnswer((_) async => session);

    final strategy = PasswordAuthStrategy(
      repo: repo,
      email: 'runte.makayla@example.com',
      password: 'password',
    );

    final result = await strategy.login();

    expect(result, session);

    final captured = verify(() => repo.loginWithPassword(captureAny())).captured.single as LoginRequestModel;
    expect(captured.email, 'runte.makayla@example.com');
    expect(captured.password, 'password');
  });
}
