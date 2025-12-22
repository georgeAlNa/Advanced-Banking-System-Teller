import 'deposit_flow_state.dart';

class DepositFlowMachine {
  DepositFlowState _state = const DraftState();

  DepositFlowState get state => _state;

  DepositFlowState validate({
    required String accountNumber,
    required String amountText,
    required String paymentMethod,
  }) {
    final amount = double.tryParse(amountText);
    final ok = accountNumber.trim().isNotEmpty &&
        amount != null &&
        amount > 0 &&
        paymentMethod.trim().isNotEmpty;

    _state = ok ? const ValidState() : const DraftState();
    return _state;
  }

  void submitting() => _state = const SubmittingState();
  void success() => _state = const SuccessState();
  void failure(String msg) => _state = FailureState(msg);
}