import '../models/deposit_request_model.dart';
import '../models/deposit_response_model.dart';

abstract class TellerDepositRepo {
  Future<DepositDataModel> deposit(DepositRequestModel request);
}
