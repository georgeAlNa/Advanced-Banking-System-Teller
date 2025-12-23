import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:advanced_banking_system_teller_web/core/networking/network_info.dart';
import 'package:advanced_banking_system_teller_web/core/networking/error/error_handler/network_exceptions.dart';

import 'package:advanced_banking_system_teller_web/features/pending_approvals/data/datasources/pending_approvals_remote_data_source.dart';
import 'package:advanced_banking_system_teller_web/features/pending_approvals/data/models/pending_approvals_models.dart';
import 'package:advanced_banking_system_teller_web/features/pending_approvals/data/repos/pending_approvals_repo_impl.dart';

class _MockNetworkInfo extends Mock implements NetworkInfo {}

class _MockRemote extends Mock implements PendingApprovalsRemoteDataSource {}

class _MockResponse extends Mock implements PendingApprovalsResponseModel {}

void main() {
  late NetworkInfo networkInfo;
  late PendingApprovalsRemoteDataSource remote;
  late PendingApprovalsRepoImpl repo;

  setUp(() {
    networkInfo = _MockNetworkInfo();
    remote = _MockRemote();
    repo = PendingApprovalsRepoImpl(networkInfo, remote: remote);
  });

  test('throws noInternetConnection when offline', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => false);

    expect(
      () => repo.getPendingApprovals(page: 1),
      throwsA(const NetworkExceptions.noInternetConnection()),
    );

    verify(() => networkInfo.isConnected).called(1);
    verifyNever(() => remote.getPendingApprovals(page: any()));
  });

  test('returns response when online', () async {
    final res = _MockResponse();

    when(() => networkInfo.isConnected).thenAnswer((_) async => true);
    when(
      () => remote.getPendingApprovals(page: 1),
    ).thenAnswer((_) async => res);

    final out = await repo.getPendingApprovals(page: 1);

    expect(out, same(res));
    verify(() => remote.getPendingApprovals(page: 1)).called(1);
  });

  test('maps remote exception to NetworkExceptions when online', () async {
    when(() => networkInfo.isConnected).thenAnswer((_) async => true);
    when(
      () => remote.getPendingApprovals(page: 1),
    ).thenThrow(Exception('boom'));

    expect(
      () => repo.getPendingApprovals(page: 1),
      throwsA(isA<NetworkExceptions>()),
    );
  });
}
