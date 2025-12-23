import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:advanced_banking_system_teller_web/core/networking/network_info.dart';
import 'package:advanced_banking_system_teller_web/core/networking/error/error_handler/network_exceptions.dart';

import 'package:advanced_banking_system_teller_web/features/deposit/data/datasources/teller_deposit_remote_dara_source.dart';
import 'package:advanced_banking_system_teller_web/features/deposit/data/models/deposit_request_model.dart';
import 'package:advanced_banking_system_teller_web/features/deposit/data/models/deposit_response_model.dart';
import 'package:advanced_banking_system_teller_web/features/deposit/data/repos/teller_deposit_repo_impl.dart';

class _MockNetworkInfo extends Mock implements NetworkInfo {}

class _MockRemote extends Mock implements TellerDepositRemoteDataSource {}

class _MockDepositResponse extends Mock implements DepositResponseModel {}

class _MockDepositData extends Mock implements DepositDataModel {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      DepositRequestModel(
        accountNumber: 'ACC000',
        amount: 1.0,
        paymentMethod: 'cash',
        description: '',
      ),
    );
  });

  late NetworkInfo networkInfo;
  late TellerDepositRemoteDataSource remote;
  late TellerDepositRepoImpl repo;

  final req = DepositRequestModel(
    accountNumber: 'ACC91642420',
    amount: 200.0,
    paymentMethod: 'cash',
    description: 'x',
  );

  setUp(() {
    networkInfo = _MockNetworkInfo();
    remote = _MockRemote();
    repo = TellerDepositRepoImpl(networkInfo: networkInfo, remote: remote);
  });

  test('throws noInternetConnection when offline', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => false);

    expect(
      () => repo.deposit(req),
      throwsA(const NetworkExceptions.noInternetConnection()),
    );
    verifyNever(() => remote.deposit(any()));
  });

  test('returns data when success=true and data!=null', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => true);

    final resp = _MockDepositResponse();
    final data = _MockDepositData();

    when(() => remote.deposit(any())).thenAnswer((_) async => resp);
    when(() => resp.success).thenReturn(true);
    when(() => resp.data).thenReturn(data);

    final result = await repo.deposit(req);

    expect(result, same(data));
    verify(() => remote.deposit(any())).called(1);
  });

  test('throws NetworkExceptions when success=false', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => true);

    final resp = _MockDepositResponse();
    when(() => remote.deposit(any())).thenAnswer((_) async => resp);
    when(() => resp.success).thenReturn(false);
    when(() => resp.message).thenReturn('Deposit failed');

    expect(() => repo.deposit(req), throwsA(isA<NetworkExceptions>()));
  });

  test('maps remote exception to NetworkExceptions', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => true);

    when(() => remote.deposit(any())).thenThrow(Exception('boom'));

    expect(() => repo.deposit(req), throwsA(isA<NetworkExceptions>()));
  });
}
