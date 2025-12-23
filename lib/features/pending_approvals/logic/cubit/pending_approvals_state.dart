part of 'pending_approvals_cubit.dart';

@freezed
class PendingApprovalsState with _$PendingApprovalsState {
  const factory PendingApprovalsState.initial() = _Initial;
  const factory PendingApprovalsState.loading() = _Loading;

  const factory PendingApprovalsState.success({
    required List<PendingApprovalItemModel> items,
    required PaginationModel? pagination,
  }) = _Success;

  const factory PendingApprovalsState.error({required String message}) = _Error;
}
