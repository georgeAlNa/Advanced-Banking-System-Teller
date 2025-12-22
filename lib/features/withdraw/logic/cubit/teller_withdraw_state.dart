part of 'teller_withdraw_cubit.dart';

@freezed
class TellerWithdrawState with _$TellerWithdrawState {
  const factory TellerWithdrawState.ready({
    required String accountNumber,
    required String amountText,
    required bool customerIdVerified,
    required String description,
    required bool canSubmit,
  }) = _Ready;

  const factory TellerWithdrawState.submitting({
    required String accountNumber,
    required String amountText,
    required bool customerIdVerified,
    required String description,
  }) = _Submitting;

  const factory TellerWithdrawState.success({
    required WithdrawalTransactionModel data,
  }) = _Success;

  const factory TellerWithdrawState.error({
    required String message,
    required String accountNumber,
    required String amountText,
    required bool customerIdVerified,
    required String description,
    required bool canSubmit,
  }) = _Error;
}
