import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../dashboard/logic/services/dashboard_event_bus.dart';
import '../../../dashboard/logic/services/dashboard_events.dart';
import '../../data/models/withdraw_request_model.dart';
import '../../data/models/withdraw_response_model.dart';
import '../../data/repos/teller_withdraw_repo.dart';

part 'teller_withdraw_state.dart';
part 'teller_withdraw_cubit.freezed.dart';

class TellerWithdrawCubit extends Cubit<TellerWithdrawState> {
  final TellerWithdrawRepo repo;
  final DashboardEventBus? eventBus;

  TellerWithdrawCubit({required this.repo, this.eventBus})
    : super(
        const TellerWithdrawState.ready(
          accountNumber: '',
          amountText: '',
          customerIdVerified: false,
          description: '',
          canSubmit: false,
        ),
      );

  void setAccountNumber(String v) => _update(accountNumber: v);
  void setAmountText(String v) => _update(amountText: v);
  void setDescription(String v) => _update(description: v);
  void setCustomerIdVerified(bool v) => _update(customerIdVerified: v);

  void _update({
    String? accountNumber,
    String? amountText,
    bool? customerIdVerified,
    String? description,
  }) {
    state.maybeWhen(
      ready: (acc, amt, verified, desc, _) {
        final newAcc = accountNumber ?? acc;
        final newAmt = amountText ?? amt;
        final newVerified = customerIdVerified ?? verified;
        final newDesc = description ?? desc;

        final parsed = double.tryParse(newAmt);
        final canSubmit =
            newAcc.trim().isNotEmpty &&
            (parsed ?? 0) > 0 &&
            newVerified == true;

        emit(
          TellerWithdrawState.ready(
            accountNumber: newAcc,
            amountText: newAmt,
            customerIdVerified: newVerified,
            description: newDesc,
            canSubmit: canSubmit,
          ),
        );
      },
      error: (msg, acc, amt, verified, desc, _) {
        final newAcc = accountNumber ?? acc;
        final newAmt = amountText ?? amt;
        final newVerified = customerIdVerified ?? verified;
        final newDesc = description ?? desc;

        final parsed = double.tryParse(newAmt);
        final canSubmit =
            newAcc.trim().isNotEmpty &&
            (parsed ?? 0) > 0 &&
            newVerified == true;

        emit(
          TellerWithdrawState.ready(
            accountNumber: newAcc,
            amountText: newAmt,
            customerIdVerified: newVerified,
            description: newDesc,
            canSubmit: canSubmit,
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
        TellerWithdrawState.error(
          message: 'Please fill fields and verify customer ID.',
          accountNumber: current.accountNumber,
          amountText: current.amountText,
          customerIdVerified: current.customerIdVerified,
          description: current.description,
          canSubmit: current.canSubmit,
        ),
      );
      return;
    }

    emit(
      TellerWithdrawState.submitting(
        accountNumber: current.accountNumber,
        amountText: current.amountText,
        customerIdVerified: current.customerIdVerified,
        description: current.description,
      ),
    );

    try {
      final request = WithdrawRequestModel(
        accountNumber: current.accountNumber.trim(),
        amount: double.tryParse(current.amountText),
        customerIdVerified: current.customerIdVerified,
        description: current.description.trim().isEmpty
            ? null
            : current.description.trim(),
      );

      final response = await repo.withdraw(request);

      final data = response.data;
      if (response.success != true || data == null) {
        throw Exception(response.message ?? 'Withdrawal failed');
      }

      emit(TellerWithdrawState.success(data: data));
      eventBus?.publish(
        TransactionCreated(
          amount: (data.totalAmount ?? data.amount ?? 0).toDouble(),
          type: 'withdraw',
          actor: 'Teller',
        ),
      );
    } catch (e) {
      emit(
        TellerWithdrawState.error(
          message: e.toString(),
          accountNumber: current.accountNumber,
          amountText: current.amountText,
          customerIdVerified: current.customerIdVerified,
          description: current.description,
          canSubmit: current.canSubmit,
        ),
      );
      emit(current); // يرجع للحالة السابقة
    }
  }

  void reset() {
    emit(
      const TellerWithdrawState.ready(
        accountNumber: '',
        amountText: '',
        customerIdVerified: false,
        description: '',
        canSubmit: false,
      ),
    );
  }
}
