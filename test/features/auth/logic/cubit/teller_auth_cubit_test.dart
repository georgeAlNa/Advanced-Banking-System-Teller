import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:advanced_banking_system_teller_web/features/auth/data/models/login_request_model.dart';
import 'package:advanced_banking_system_teller_web/features/auth/data/models/auth_session_model.dart';
import 'package:advanced_banking_system_teller_web/features/auth/data/models/user_role.dart';
import 'package:advanced_banking_system_teller_web/features/auth/data/repos/teller_auth_repo.dart';
import 'package:advanced_banking_system_teller_web/features/auth/logic/cubit/teller_auth_cubit.dart';
import 'package:advanced_banking_system_teller_web/features/auth/logic/services/auth_method.dart';

class _MockRepo extends Mock implements TellerAuthRepo {}

void main() {
  setUpAll(() {
    registerFallbackValue(LoginRequestModel(email: '', password: ''));
  });

  late TellerAuthRepo repo;

  setUp(() {
    repo = _MockRepo();
  });

  blocTest<TellerAuthCubit, TellerAuthState>(
    'emits [loading, success] when password login succeeds',
    build: () {
      const session = AuthSessionModel(
        accessToken: 'token',
        role: UserRole.teller,
        displayName: 'Stephen',
      );

      when(
        () => repo.loginWithPassword(any()),
      ).thenAnswer((_) async => session);

      return TellerAuthCubit(repo: repo);
    },
    act: (cubit) async {
      cubit.changeMethod(AuthMethod.password);
      cubit.setEmail('adaline.wuckert@example.org');
      cubit.setPassword('password');
      await cubit.login();
    },
    skip: 3,
    expect: () => [
      const TellerAuthState.loading(),
      const TellerAuthState.success(
        session: AuthSessionModel(
          accessToken: 'token',
          role: UserRole.teller,
          displayName: 'Stephen',
        ),
      ),
    ],
    verify: (_) => verify(() => repo.loginWithPassword(any())).called(1),
  );

  blocTest<TellerAuthCubit, TellerAuthState>(
    'emits [loading, error, ready(previous)] when login throws',
    build: () {
      when(
        () => repo.loginWithPassword(any()),
      ).thenThrow(Exception('Invalid credentials'));
      return TellerAuthCubit(repo: repo);
    },
    act: (cubit) async {
      cubit.changeMethod(AuthMethod.password);
      cubit.setEmail('x@x.com');
      cubit.setPassword('bad');
      await cubit.login();
    },
    skip: 3, 
    expect: () => [
      const TellerAuthState.loading(),
      isA<TellerAuthState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Error'),
      ),
      isA<TellerAuthState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Ready'),
      ),
    ],
  );
}
