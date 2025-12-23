import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:advanced_banking_system_teller_web/features/withdraw/data/models/withdraw_request_model.dart';
import 'package:advanced_banking_system_teller_web/features/withdraw/data/models/withdraw_response_model.dart';
import 'package:advanced_banking_system_teller_web/features/withdraw/data/repos/teller_withdraw_repo.dart';
import 'package:advanced_banking_system_teller_web/features/withdraw/logic/cubit/teller_withdraw_cubit.dart';

import 'package:advanced_banking_system_teller_web/features/dashboard/logic/services/dashboard_event_bus.dart';
import 'package:advanced_banking_system_teller_web/features/dashboard/logic/services/dashboard_events.dart';

class _MockWithdrawRepo extends Mock implements TellerWithdrawRepo {}

class _MockEventBus extends Mock implements DashboardEventBus {}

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
    registerFallbackValue(
      TransactionCreated(amount: 0, type: 'withdraw', actor: 'Teller'),
    );
  });

  late TellerWithdrawRepo repo;
  late DashboardEventBus bus;

  setUp(() {
    repo = _MockWithdrawRepo();
    bus = _MockEventBus();
  });

  blocTest<TellerWithdrawCubit, TellerWithdrawState>(
    'emits [error] when submit called while canSubmit=false',
    build: () => TellerWithdrawCubit(repo: repo, eventBus: bus),
    act: (cubit) async => cubit.submit(),
    expect: () => [
      isA<TellerWithdrawState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Error'),
      ),
    ],
    verify: (_) {
      verifyNever(() => repo.withdraw(any()));
      verifyNever(() => bus.publish(any()));
    },
  );

  blocTest<TellerWithdrawCubit, TellerWithdrawState>(
    'emits ready updates then submitting then success + publishes dashboard event',
    build: () {
      final resp = _MockWithdrawResponse();
      when(() => repo.withdraw(any())).thenAnswer((_) async => resp);
      return TellerWithdrawCubit(repo: repo, eventBus: bus);
    },
    act: (cubit) async {
      cubit.setAccountNumber('ACC91642420');
      cubit.setAmountText('200');
      cubit.setCustomerIdVerified(true);
      cubit.setDescription('Teller withdrawal');
      await cubit.submit();
    },
    expect: () => [
      const TellerWithdrawState.ready(
        accountNumber: 'ACC91642420',
        amountText: '',
        customerIdVerified: false,
        description: '',
        canSubmit: false,
      ),
      const TellerWithdrawState.ready(
        accountNumber: 'ACC91642420',
        amountText: '200',
        customerIdVerified: false,
        description: '',
        canSubmit: false,
      ),
      const TellerWithdrawState.ready(
        accountNumber: 'ACC91642420',
        amountText: '200',
        customerIdVerified: true,
        description: '',
        canSubmit: true,
      ),
      const TellerWithdrawState.ready(
        accountNumber: 'ACC91642420',
        amountText: '200',
        customerIdVerified: true,
        description: 'Teller withdrawal',
        canSubmit: true,
      ),
      const TellerWithdrawState.submitting(
        accountNumber: 'ACC91642420',
        amountText: '200',
        customerIdVerified: true,
        description: 'Teller withdrawal',
      ),
      isA<TellerWithdrawState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Success'),
      ),
    ],
    verify: (_) {
      verify(() => repo.withdraw(any())).called(1);
      verify(
        () => bus.publish(
          any(
            that: isA<TransactionCreated>()
                .having((e) => e.type, 'type', 'withdraw')
                .having((e) => e.amount, 'amount', 200.0),
          ),
        ),
      ).called(1);
    },
  );

  blocTest<TellerWithdrawCubit, TellerWithdrawState>(
    'emits ready updates then submitting then error then ready(previous) when repo throws (matches your output)',
    build: () {
      when(
        () => repo.withdraw(any()),
      ).thenThrow(Exception('Withdrawal failed'));
      return TellerWithdrawCubit(repo: repo, eventBus: bus);
    },
    act: (cubit) async {
      cubit.setAccountNumber('ACC91642420');
      cubit.setAmountText('200');
      cubit.setCustomerIdVerified(true);
      cubit.setDescription('Teller withdrawal');
      await cubit.submit();
    },
    expect: () => [
      const TellerWithdrawState.ready(
        accountNumber: 'ACC91642420',
        amountText: '',
        customerIdVerified: false,
        description: '',
        canSubmit: false,
      ),
      const TellerWithdrawState.ready(
        accountNumber: 'ACC91642420',
        amountText: '200',
        customerIdVerified: false,
        description: '',
        canSubmit: false,
      ),
      const TellerWithdrawState.ready(
        accountNumber: 'ACC91642420',
        amountText: '200',
        customerIdVerified: true,
        description: '',
        canSubmit: true,
      ),
      const TellerWithdrawState.ready(
        accountNumber: 'ACC91642420',
        amountText: '200',
        customerIdVerified: true,
        description: 'Teller withdrawal',
        canSubmit: true,
      ),
      const TellerWithdrawState.submitting(
        accountNumber: 'ACC91642420',
        amountText: '200',
        customerIdVerified: true,
        description: 'Teller withdrawal',
      ),
      isA<TellerWithdrawState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Error'),
      ),
      isA<TellerWithdrawState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Ready'),
      ),
    ],
    verify: (_) {
      verify(() => repo.withdraw(any())).called(1);
      verifyNever(() => bus.publish(any()));
    },
  );
}
