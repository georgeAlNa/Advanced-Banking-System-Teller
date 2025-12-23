import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/transaction_approve_models.dart';
import '../../data/repos/transaction_approve_repo.dart';

part 'transaction_approve_state.dart';
part 'transaction_approve_cubit.freezed.dart';

class TransactionApproveCubit extends Cubit<TransactionApproveState> {
  final TransactionApproveRepo repo;

  TransactionApproveCubit({required this.repo})
    : super(
        const TransactionApproveState.ready(
          transactionIdText: '',
          canSubmit: false,
        ),
      );

  void setTransactionId(String v) {
    final txt = v.trim();
    final id = int.tryParse(txt);
    emit(
      TransactionApproveState.ready(
        transactionIdText: txt,
        canSubmit: id != null && id > 0,
      ),
    );
  }

  Future<void> submit() async {
    final s = state;
    if (s is! _Ready) return;

    final id = int.tryParse(s.transactionIdText);
    if (id == null || id <= 0) {
      emit(
        TransactionApproveState.error(
          message: 'Enter valid transaction id',
          transactionIdText: s.transactionIdText,
        ),
      );
      emit(s);
      return;
    }

    emit(
      TransactionApproveState.submitting(
        transactionIdText: s.transactionIdText,
      ),
    );
    try {
      final tx = await repo.approve(transactionId: id);
      emit(TransactionApproveState.success(data: tx));
    } catch (e) {
      emit(
        TransactionApproveState.error(
          message: e.toString(),
          transactionIdText: s.transactionIdText,
        ),
      );
      emit(s);
    }
  }

  void reset() => emit(
    const TransactionApproveState.ready(
      transactionIdText: '',
      canSubmit: false,
    ),
  );
}
