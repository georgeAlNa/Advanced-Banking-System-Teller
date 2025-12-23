import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/dashboard_models.dart';
import '../../data/repos/teller_dashboard_repo.dart';
import '../services/dashboard_events.dart';

part 'teller_dashboard_state.dart';
part 'teller_dashboard_cubit.freezed.dart';

class TellerDashboardCubit extends Cubit<TellerDashboardState> {
  final TellerDashboardRepo repo;

  TellerDashboardCubit({required this.repo})
    : super(TellerDashboardState.initial());

  Future<void> load() async {
    emit(const TellerDashboardState.loading());
    try {
      final snapshot = await repo.loadSnapshot();
      emit(TellerDashboardState.success(snapshot: snapshot));
    } catch (e) {
      emit(TellerDashboardState.error(message: e.toString()));
    }
  }

  /// This is where Observer updates the UI (called by DashboardEventListener)
  void updateFromEvent(DashboardEvent event) {
    state.maybeWhen(
      success: (snapshot) {
        final updated = _applyEvent(snapshot, event);
        emit(TellerDashboardState.success(snapshot: updated));
      },
      orElse: () {},
    );
  }

  DashboardSnapshotModel _applyEvent(
    DashboardSnapshotModel snapshot,
    DashboardEvent event,
  ) {
    if (event is TransactionCreated) {
      final k = snapshot.kpis.copyWith(
        todayTransactions: snapshot.kpis.todayTransactions + 1,
        totalDeposits: event.type == 'deposit'
            ? snapshot.kpis.totalDeposits + event.amount
            : snapshot.kpis.totalDeposits,
        totalWithdrawals: event.type == 'withdraw'
            ? snapshot.kpis.totalWithdrawals + event.amount
            : snapshot.kpis.totalWithdrawals,
      );

      final activity = DashboardActivityModel(
        id: 'evt-${Random().nextInt(999999)}',
        type: event.type,
        actor: event.actor,
        amount: event.amount,
        createdAt: DateTime.now().toString(),
      );

      return DashboardSnapshotModel(
        kpis: k,
        alerts: snapshot.alerts,
        recentActivity: [activity, ...snapshot.recentActivity].take(8).toList(),
      );
    }

    if (event is AlertRaised) {
      final alert = DashboardAlertModel(
        id: 'al-${Random().nextInt(999999)}',
        title: event.title,
        message: event.message,
        severity: event.severity,
        createdAt: DateTime.now().toString(),
      );

      return DashboardSnapshotModel(
        kpis: snapshot.kpis,
        alerts: [alert, ...snapshot.alerts].take(6).toList(),
        recentActivity: snapshot.recentActivity,
      );
    }

    return snapshot;
  }
}
