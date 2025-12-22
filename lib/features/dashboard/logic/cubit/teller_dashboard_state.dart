part of 'teller_dashboard_cubit.dart';

@freezed
class TellerDashboardState with _$TellerDashboardState {
  const factory TellerDashboardState.initial() = _Initial;
  const factory TellerDashboardState.loading() = _Loading;

  const factory TellerDashboardState.success({
    required DashboardSnapshotModel snapshot,
  }) = _Success;

  const factory TellerDashboardState.error({required String message}) = _Error;
}
