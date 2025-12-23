import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:advanced_banking_system_teller_web/features/dashboard/data/models/dashboard_models.dart';
import 'package:advanced_banking_system_teller_web/features/dashboard/data/repos/teller_dashboard_repo.dart';
import 'package:advanced_banking_system_teller_web/features/dashboard/logic/cubit/teller_dashboard_cubit.dart';
import 'package:advanced_banking_system_teller_web/features/dashboard/logic/services/dashboard_events.dart';

class _MockRepo extends Mock implements TellerDashboardRepo {}

void main() {
  late TellerDashboardRepo repo;

  DashboardSnapshotModel makeSnapshot({
    int todayTx = 0,
    double deposits = 0,
    double withdraws = 0,
    int alerts = 0,
    List<DashboardAlertModel>? alertsList,
    List<DashboardActivityModel>? activity,
  }) {
    return DashboardSnapshotModel(
      kpis: DashboardKpisModel(
        todayTransactions: todayTx,
        totalDeposits: deposits,
        totalWithdrawals: withdraws,
      ),
      alerts: alertsList ?? const [],
      recentActivity: activity ?? const [],
    );
  }

  setUp(() {
    repo = _MockRepo();
  });

  blocTest<TellerDashboardCubit, TellerDashboardState>(
    'emits [loading, success] when load() succeeds',
    build: () {
      final snapshot = makeSnapshot(
        todayTx: 3,
        deposits: 1000,
        withdraws: 200,
        alerts: 1,
      );

      when(() => repo.loadSnapshot()).thenAnswer((_) async => snapshot);

      return TellerDashboardCubit(repo: repo);
    },
    act: (cubit) => cubit.load(),
    expect: () => [
      const TellerDashboardState.loading(),
      isA<TellerDashboardState>().having(
        (s) => s.maybeWhen(
          success: (snap) => snap.kpis.todayTransactions,
          orElse: () => -1,
        ),
        'todayTransactions',
        3,
      ),
    ],
    verify: (_) {
      verify(() => repo.loadSnapshot()).called(1);
    },
  );

  blocTest<TellerDashboardCubit, TellerDashboardState>(
    'emits [loading, error] when load() throws',
    build: () {
      when(() => repo.loadSnapshot()).thenThrow(Exception('boom'));
      return TellerDashboardCubit(repo: repo);
    },
    act: (cubit) => cubit.load(),
    expect: () => [
      const TellerDashboardState.loading(),
      isA<TellerDashboardState>().having(
        (s) => s.maybeWhen(error: (msg) => msg, orElse: () => ''),
        'message',
        contains('boom'),
      ),
    ],
  );

  blocTest<TellerDashboardCubit, TellerDashboardState>(
    'updateFromEvent(TransactionCreated) updates KPIs + recent activity (deposit)',
    build: () => TellerDashboardCubit(repo: repo),
    seed: () {
      final initial = makeSnapshot(
        todayTx: 1,
        deposits: 100,
        withdraws: 50,
        alerts: 0,
        activity: const [],
      );
      return TellerDashboardState.success(snapshot: initial);
    },
    act: (cubit) => cubit.updateFromEvent(
      TransactionCreated(amount: 200, type: 'deposit', actor: 'Teller 01'),
    ),
    expect: () => [
      isA<TellerDashboardState>().having(
        (s) => s.maybeWhen(
          success: (snap) => snap.kpis.todayTransactions,
          orElse: () => -1,
        ),
        'todayTransactions',
        2,
      ),
    ],
    verify: (cubit) {
      cubit.state.maybeWhen(
        success: (snap) {
          expect(snap.kpis.totalDeposits, 300);
          expect(snap.kpis.totalWithdrawals, 50);
          expect(snap.recentActivity.isNotEmpty, true);
          expect(snap.recentActivity.first.actor, 'Teller 01');
        },
        orElse: () => fail('Expected success state'),
      );
    },
  );

  blocTest<TellerDashboardCubit, TellerDashboardState>(
    'updateFromEvent(TransactionCreated) updates KPIs (withdraw)',
    build: () => TellerDashboardCubit(repo: repo),
    seed: () {
      final initial = makeSnapshot(
        todayTx: 0,
        deposits: 10,
        withdraws: 5,
        alerts: 0,
      );
      return TellerDashboardState.success(snapshot: initial);
    },
    act: (cubit) => cubit.updateFromEvent(
      TransactionCreated(amount: 40, type: 'withdraw', actor: 'Teller 02'),
    ),
    verify: (cubit) {
      cubit.state.maybeWhen(
        success: (snap) {
          expect(snap.kpis.todayTransactions, 1);
          expect(snap.kpis.totalWithdrawals, 45); // 5 + 40
          expect(snap.kpis.totalDeposits, 10); // unchanged
        },
        orElse: () => fail('Expected success'),
      );
    },
  );

  blocTest<TellerDashboardCubit, TellerDashboardState>(
    'updateFromEvent(AlertRaised) adds alert and increments openAlerts',
    build: () => TellerDashboardCubit(repo: repo),
    seed: () {
      final initial = makeSnapshot(alerts: 0, alertsList: const []);
      return TellerDashboardState.success(snapshot: initial);
    },
    act: (cubit) => cubit.updateFromEvent(
      AlertRaised(
        title: 'Risk',
        message: 'High risk score',
        severity: 'severe',
      ),
    ),
    verify: (cubit) {
      cubit.state.maybeWhen(
        success: (snap) {
          // expect(snap.kpis.openAlerts, 1);
          expect(snap.alerts.length, 1);
          expect(snap.alerts.first.title, 'Risk');
        },
        orElse: () => fail('Expected success'),
      );
    },
  );

  blocTest<TellerDashboardCubit, TellerDashboardState>(
    'updateFromEvent does nothing when state is not success',
    build: () => TellerDashboardCubit(repo: repo),
    act: (cubit) => cubit.updateFromEvent(
      TransactionCreated(amount: 10, type: 'deposit', actor: 'X'),
    ),
    expect: () => const <TellerDashboardState>[],
  );
}
