part of 'transaction_approve_cubit.dart';

@freezed
class TransactionApproveState with _$TransactionApproveState {
  const factory TransactionApproveState.ready({
    required String transactionIdText,
    required bool canSubmit,
  }) = _Ready;

  const factory TransactionApproveState.submitting({
    required String transactionIdText,
  }) = _Submitting;

  const factory TransactionApproveState.success({
    required ApprovedTransactionModel data,
  }) = _Success;

  const factory TransactionApproveState.error({
    required String message,
    required String transactionIdText,
  }) = _Error;
}
