import '../../../../core/networking/error/error_handler/network_exceptions.dart';
import '../../../../core/networking/network_info.dart';
import '../datasources/teller_deposit_remote_dara_source.dart';
import '../models/deposit_request_model.dart';
import '../models/deposit_response_model.dart';
import 'teller_deposit_repo.dart';

class TellerDepositRepoImpl implements TellerDepositRepo {
  final TellerDepositRemoteDataSource remote;
  final NetworkInfo networkInfo;

  TellerDepositRepoImpl({required this.remote, required this.networkInfo});

  @override
  Future<DepositDataModel> deposit(DepositRequestModel request) async {
    if (await networkInfo.isConnected) {
      try {
        final resp = await remote.deposit(request);

        if (resp.success != true || resp.data == null) {
          throw Exception(resp.message ?? 'Deposit failed');
        }

        return resp.data!;
      } catch (e) {
        final exception = NetworkExceptions.getException(e);
        throw exception;
      }
    } else {
      throw const NetworkExceptions.noInternetConnection();
    }
  }
}
