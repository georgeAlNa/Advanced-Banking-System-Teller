import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:advanced_banking_system_teller_web/core/networking/network_info.dart';
import 'package:advanced_banking_system_teller_web/core/networking/error/error_handler/network_exceptions.dart';

import 'package:advanced_banking_system_teller_web/features/withdraw/data/datasources/teller_withdraw_remote_data_source.dart';
import 'package:advanced_banking_system_teller_web/features/withdraw/data/models/withdraw_request_model.dart';
import 'package:advanced_banking_system_teller_web/features/withdraw/data/models/withdraw_response_model.dart';
import 'package:advanced_banking_system_teller_web/features/withdraw/data/repos/teller_withdraw_repo_impl.dart';

class _MockNetworkInfo extends Mock implements NetworkInfo {}

class _MockRemote extends Mock implements TellerWithdrawRemoteDataSource {}

class _MockWithdrawResponse extends Mock implements WithdrawResponseModel {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      WithdrawRequestModel(
        accountNumber: 'ACC000',
        amount: 1.0,
        customerIdVerified: true,
        description: '',
      ),
    );
  });

  late NetworkInfo networkInfo;
  late TellerWithdrawRemoteDataSource remote;
  late TellerWithdrawRepoImpl repo;

  final req = WithdrawRequestModel(
    accountNumber: 'ACC91642420',
    amount: 200.0,
    customerIdVerified: true,
    description: 'x',
  );

  setUp(() {
    networkInfo = _MockNetworkInfo();
    remote = _MockRemote();
    repo = TellerWithdrawRepoImpl(networkInfo: networkInfo, remote: remote);
  });

  test('throws noInternetConnection when offline', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => false);

    expect(
      () => repo.withdraw(req),
      throwsA(const NetworkExceptions.noInternetConnection()),
    );
    verifyNever(() => remote.withdraw(any()));
  });

  test('returns response when connected', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => true);

    final resp = _MockWithdrawResponse();
    when(() => remote.withdraw(any())).thenAnswer((_) async => resp);

    final result = await repo.withdraw(req);

    expect(result, same(resp));
    verify(() => remote.withdraw(any())).called(1);
  });

  test('maps remote exception to NetworkExceptions', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => true);

    when(() => remote.withdraw(any())).thenThrow(Exception('boom'));

    expect(() => repo.withdraw(req), throwsA(isA<NetworkExceptions>()));
  });
}
