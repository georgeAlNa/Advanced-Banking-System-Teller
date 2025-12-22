import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../dashboard/logic/services/dashboard_event_bus.dart';
import '../../../dashboard/logic/services/dashboard_events.dart';
import '../../data/models/deposit_request_model.dart';
import '../../data/models/deposit_response_model.dart';
import '../../data/repos/teller_deposit_repo.dart';
import '../services/deposit_flow_machine.dart';

part 'teller_deposit_state.dart';
part 'teller_deposit_cubit.freezed.dart';

class TellerDepositCubit extends Cubit<TellerDepositState> {
  final TellerDepositRepo repo;
  final DashboardEventBus? eventBus;
  final DepositFlowMachine flow;
  TellerDepositCubit({
    required this.repo,
    this.eventBus,
    DepositFlowMachine? flow,
  }) : flow = flow ?? DepositFlowMachine(),
       super(
         const TellerDepositState.ready(
           accountNumber: '',
           amountText: '',
           paymentMethod: 'cash',
           description: '',
           canSubmit: false,
         ),
       );

  void setAccountNumber(String v) => _update(accountNumber: v);
  void setAmountText(String v) => _update(amountText: v);
  void setPaymentMethod(String v) => _update(paymentMethod: v);
  void setDescription(String v) => _update(description: v);

  void _update({
    String? accountNumber,
    String? amountText,
    String? paymentMethod,
    String? description,
  }) {
    state.maybeWhen(
      ready: (a, amt, pm, d, can) {
        final newAccount = accountNumber ?? a;
        final newAmt = amountText ?? amt;
        final newPm = paymentMethod ?? pm;
        final newDesc = description ?? d;

        final s = flow.validate(
          accountNumber: newAccount,
          amountText: newAmt,
          paymentMethod: newPm,
        );

        emit(
          TellerDepositState.ready(
            accountNumber: newAccount,
            amountText: newAmt,
            paymentMethod: newPm,
            description: newDesc,
            canSubmit: s.canSubmit,
          ),
        );
      },
      error: (_, a, amt, pm, d, __) {
        final newAccount = accountNumber ?? a;
        final newAmt = amountText ?? amt;
        final newPm = paymentMethod ?? pm;
        final newDesc = description ?? d;

        final s = flow.validate(
          accountNumber: newAccount,
          amountText: newAmt,
          paymentMethod: newPm,
        );

        emit(
          TellerDepositState.ready(
            accountNumber: newAccount,
            amountText: newAmt,
            paymentMethod: newPm,
            description: newDesc,
            canSubmit: s.canSubmit,
          ),
        );
      },
      orElse: () {},
    );
  }

  Future<void> submit() async {
    final current = state;
    if (current is! _Ready) return;
    if (!current.canSubmit) {
      emit(
        TellerDepositState.error(
          message: 'Please fill all fields correctly.',
          accountNumber: current.accountNumber,
          amountText: current.amountText,
          paymentMethod: current.paymentMethod,
          description: current.description,
          canSubmit: current.canSubmit,
        ),
      );
      return;
    }

    flow.submitting();
    emit(
      TellerDepositState.submitting(
        accountNumber: current.accountNumber,
        amountText: current.amountText,
        paymentMethod: current.paymentMethod,
        description: current.description,
      ),
    );

    try {
      final amount = double.parse(current.amountText);

      final data = await repo.deposit(
        DepositRequestModel(
          accountNumber: current.accountNumber.trim(),
          amount: amount,
          paymentMethod: current.paymentMethod,
          description: current.description.trim().isEmpty
              ? null
              : current.description.trim(),
        ),
      );

      flow.success();
      emit(TellerDepositState.success(data: data));

      eventBus?.publish(
        TransactionCreated(
          amount: data.amount ?? amount,
          type: 'deposit',
          actor: 'Teller',
        ),
      );
    } catch (e) {
      flow.failure(e.toString());
      emit(
        TellerDepositState.error(
          message: e.toString(),
          accountNumber: current.accountNumber,
          amountText: current.amountText,
          paymentMethod: current.paymentMethod,
          description: current.description,
          canSubmit: true,
        ),
      );
    }
  }

  void reset() {
    flow.validate(accountNumber: '', amountText: '', paymentMethod: 'cash');
    emit(
      const TellerDepositState.ready(
        accountNumber: '',
        amountText: '',
        paymentMethod: 'cash',
        description: '',
        canSubmit: false,
      ),
    );
  }
}
