import '../models/withdraw_request_model.dart';
import '../models/withdraw_response_model.dart';

abstract class TellerWithdrawRepo {
  Future<WithdrawResponseModel> withdraw(WithdrawRequestModel request);
}
