import '../../../../core/networking/error/error_handler/network_exceptions.dart';
import '../../../../core/networking/network_info.dart';
import '../datasources/teller_withdraw_remote_data_source.dart';
import '../models/withdraw_request_model.dart';
import '../models/withdraw_response_model.dart';
import 'teller_withdraw_repo.dart';

class TellerWithdrawRepoImpl implements TellerWithdrawRepo {
  final NetworkInfo networkInfo;
  final TellerWithdrawRemoteDataSource remote;

  TellerWithdrawRepoImpl({required this.networkInfo, required this.remote});

  @override
  Future<WithdrawResponseModel> withdraw(WithdrawRequestModel request) async {
    if (await networkInfo.isConnected) {
      try {
        return await remote.withdraw(request);
      } catch (e) {
        throw NetworkExceptions.getException(e);
      }
    } else {
      throw const NetworkExceptions.noInternetConnection();
    }
  }
}
