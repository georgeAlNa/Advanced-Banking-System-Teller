import 'package:advanced_banking_system_teller_web/features/auth/data/models/auth_session_model.dart'
    show AuthSessionModel;
import 'package:flutter_test/flutter_test.dart';

import 'package:advanced_banking_system_teller_web/features/auth/data/repos/teller_auth_repo.dart';
import 'package:advanced_banking_system_teller_web/features/auth/logic/services/auth_method.dart';
import 'package:advanced_banking_system_teller_web/features/auth/logic/services/auth_strategy_factory.dart';
import 'package:advanced_banking_system_teller_web/features/auth/logic/services/password_auth_strategy.dart';
import 'package:advanced_banking_system_teller_web/features/auth/logic/services/otp_auth_strategy.dart';
import 'package:advanced_banking_system_teller_web/features/auth/logic/services/sso_auth_strategy.dart';

class _FakeRepo implements TellerAuthRepo {
  @override
  Future<AuthSessionModel> loginWithOtp(String phoneOrEmail, String otp) =>
      throw UnimplementedError();
  @override
  Future<AuthSessionModel> loginWithPassword(login) =>
      throw UnimplementedError();
  @override
  Future<AuthSessionModel> loginWithSso(String provider, String ssoToken) =>
      throw UnimplementedError();
}

void main() {
  test('Factory returns PasswordAuthStrategy when method=password', () {
    final f = AuthStrategyFactory();
    final s = f.create(
      repo: _FakeRepo(),
      method: AuthMethod.password,
      email: 'a@a.com',
      password: '1234',
      phoneOrEmail: '',
      otp: '',
      ssoProvider: 'google',
      ssoToken: 't',
    );
    expect(s, isA<PasswordAuthStrategy>());
  });

  test('Factory returns OtpAuthStrategy when method=otp', () {
    final f = AuthStrategyFactory();
    final s = f.create(
      repo: _FakeRepo(),
      method: AuthMethod.otp,
      email: '',
      password: '',
      phoneOrEmail: 'x',
      otp: '123456',
      ssoProvider: 'google',
      ssoToken: 't',
    );
    expect(s, isA<OtpAuthStrategy>());
  });

  test('Factory returns SsoAuthStrategy when method=sso', () {
    final f = AuthStrategyFactory();
    final s = f.create(
      repo: _FakeRepo(),
      method: AuthMethod.sso,
      email: '',
      password: '',
      phoneOrEmail: '',
      otp: '',
      ssoProvider: 'google',
      ssoToken: 'demo',
    );
    expect(s, isA<SsoAuthStrategy>());
  });
}
