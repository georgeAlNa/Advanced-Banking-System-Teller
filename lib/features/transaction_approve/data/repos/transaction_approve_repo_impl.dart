import '../../../../core/networking/error/error_handler/network_exceptions.dart';
import '../../../../core/networking/network_info.dart';
import '../datasources/transaction_approve_remote_data_source.dart';
import '../models/transaction_approve_models.dart';
import 'transaction_approve_repo.dart';

class TransactionApproveRepoImpl implements TransactionApproveRepo {
  final NetworkInfo networkInfo;
  final TransactionApproveRemoteDataSource remote;

  TransactionApproveRepoImpl(this.networkInfo, {required this.remote});

  @override
  Future<ApprovedTransactionModel> approve({required int transactionId}) async {
    if (await networkInfo.isConnected) {
      try {
        return await remote.approve(transactionId: transactionId);
      } catch (e) {
        throw NetworkExceptions.getException(e);
      }
    } else {
      throw const NetworkExceptions.noInternetConnection();
    }
  }
}
