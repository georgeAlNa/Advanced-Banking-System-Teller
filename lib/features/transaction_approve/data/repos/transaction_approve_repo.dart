import '../models/transaction_approve_models.dart';

abstract class TransactionApproveRepo {
  Future<ApprovedTransactionModel> approve({required int transactionId});
}