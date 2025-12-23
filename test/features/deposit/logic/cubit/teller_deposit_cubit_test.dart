import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:advanced_banking_system_teller_web/features/deposit/data/models/deposit_request_model.dart';
import 'package:advanced_banking_system_teller_web/features/deposit/data/models/deposit_response_model.dart';
import 'package:advanced_banking_system_teller_web/features/deposit/data/repos/teller_deposit_repo.dart';
import 'package:advanced_banking_system_teller_web/features/deposit/logic/cubit/teller_deposit_cubit.dart';

import 'package:advanced_banking_system_teller_web/features/dashboard/logic/services/dashboard_event_bus.dart';
import 'package:advanced_banking_system_teller_web/features/dashboard/logic/services/dashboard_events.dart';

class _MockDepositRepo extends Mock implements TellerDepositRepo {}

class _MockEventBus extends Mock implements DashboardEventBus {}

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
    registerFallbackValue(
      TransactionCreated(amount: 0, type: 'deposit', actor: 'Teller'),
    );
  });

  late TellerDepositRepo repo;
  late DashboardEventBus bus;

  setUp(() {
    repo = _MockDepositRepo();
    bus = _MockEventBus();
  });

  blocTest<TellerDepositCubit, TellerDepositState>(
    'emits [error] when submit called while canSubmit=false',
    build: () => TellerDepositCubit(repo: repo, eventBus: bus),
    act: (cubit) async => cubit.submit(),
    expect: () => [
      isA<TellerDepositState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Error'),
      ),
    ],
    verify: (_) {
      verifyNever(() => repo.deposit(any()));
      verifyNever(() => bus.publish(any()));
    },
  );

  blocTest<TellerDepositCubit, TellerDepositState>(
    'emits ready updates then submitting then success + publishes dashboard event',
    build: () {
      final data = _MockDepositData();
      when(() => repo.deposit(any())).thenAnswer((_) async => data);
      return TellerDepositCubit(repo: repo, eventBus: bus);
    },
    act: (cubit) async {
      cubit.setAccountNumber('ACC91642420');
      cubit.setAmountText('200');
      cubit.setDescription('Teller deposit');
      await cubit.submit();
    },
    expect: () => [
      const TellerDepositState.ready(
        accountNumber: 'ACC91642420',
        amountText: '',
        paymentMethod: 'cash',
        description: '',
        canSubmit: false,
      ),
      const TellerDepositState.ready(
        accountNumber: 'ACC91642420',
        amountText: '200',
        paymentMethod: 'cash',
        description: '',
        canSubmit: true,
      ),
      const TellerDepositState.ready(
        accountNumber: 'ACC91642420',
        amountText: '200',
        paymentMethod: 'cash',
        description: 'Teller deposit',
        canSubmit: true,
      ),
      const TellerDepositState.submitting(
        accountNumber: 'ACC91642420',
        amountText: '200',
        paymentMethod: 'cash',
        description: 'Teller deposit',
      ),
      isA<TellerDepositState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Success'),
      ),
    ],
    verify: (_) {
      verify(() => repo.deposit(any())).called(1);
      verify(
        () => bus.publish(
          any(
            that: isA<TransactionCreated>()
                .having((e) => e.type, 'type', 'deposit')
                .having((e) => e.amount, 'amount', 200.0),
          ),
        ),
      ).called(1);
    },
  );

  blocTest<TellerDepositCubit, TellerDepositState>(
    'emits ready updates then submitting then error (no ready restore in your cubit)',
    build: () {
      when(() => repo.deposit(any())).thenThrow(Exception('Deposit failed'));
      return TellerDepositCubit(repo: repo, eventBus: bus);
    },
    act: (cubit) async {
      cubit.setAccountNumber('ACC91642420');
      cubit.setAmountText('200');
      await cubit.submit();
    },
    expect: () => [
      const TellerDepositState.ready(
        accountNumber: 'ACC91642420',
        amountText: '',
        paymentMethod: 'cash',
        description: '',
        canSubmit: false,
      ),
      const TellerDepositState.ready(
        accountNumber: 'ACC91642420',
        amountText: '200',
        paymentMethod: 'cash',
        description: '',
        canSubmit: true,
      ),
      const TellerDepositState.submitting(
        accountNumber: 'ACC91642420',
        amountText: '200',
        paymentMethod: 'cash',
        description: '',
      ),
      isA<TellerDepositState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Error'),
      ),
    ],
    verify: (_) {
      verify(() => repo.deposit(any())).called(1);
      verifyNever(() => bus.publish(any()));
    },
  );
}
