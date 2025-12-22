part of 'teller_deposit_cubit.dart';

@freezed
class TellerDepositState with _$TellerDepositState {
  const factory TellerDepositState.ready({
    required String accountNumber,
    required String amountText,
    required String paymentMethod,
    required String description,
    required bool canSubmit,
  }) = _Ready;

  const factory TellerDepositState.submitting({
    required String accountNumber,
    required String amountText,
    required String paymentMethod,
    required String description,
  }) = _Submitting;

  const factory TellerDepositState.success({required DepositDataModel data}) =
      _Success;

  const factory TellerDepositState.error({
    required String message,
    required String accountNumber,
    required String amountText,
    required String paymentMethod,
    required String description,
    required bool canSubmit,
  }) = _Error;
}
