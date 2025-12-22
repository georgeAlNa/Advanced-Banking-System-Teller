abstract class DepositFlowState {
  const DepositFlowState();
  bool get canSubmit;
}

class DraftState extends DepositFlowState {
  const DraftState();
  @override
  bool get canSubmit => false;
}

class ValidState extends DepositFlowState {
  const ValidState();
  @override
  bool get canSubmit => true;
}

class SubmittingState extends DepositFlowState {
  const SubmittingState();
  @override
  bool get canSubmit => false;
}

class SuccessState extends DepositFlowState {
  const SuccessState();
  @override
  bool get canSubmit => false;
}

class FailureState extends DepositFlowState {
  final String message;
  const FailureState(this.message);

  @override
  bool get canSubmit => true;
}
