import 'package:advanced_banking_system_teller_web/core/constants/shared_pref_keys.dart';
import 'package:advanced_banking_system_teller_web/core/helpers/app_shared_preferences.dart';
import 'package:dio/dio.dart';

import '../../../../core/networking/api_services_impl.dart';
import '../../../../core/networking/error/error_handler/network_exceptions.dart';
import '../../../../core/networking/app_link_url.dart';
import '../models/withdraw_request_model.dart';
import '../models/withdraw_response_model.dart';

abstract class TellerWithdrawRemoteDataSource {
  Future<WithdrawResponseModel> withdraw(WithdrawRequestModel request);
}

class TellerWithdrawRemoteDataSourceImp
    implements TellerWithdrawRemoteDataSource {
  final ApiServicesImpl api;

  TellerWithdrawRemoteDataSourceImp({required this.api});

  @override
  Future<WithdrawResponseModel> withdraw(WithdrawRequestModel request) async {
    try {
      final sharedPref = AppSharedPreferences();
      final token = sharedPref.getString(AppSharedPrefKeys.token);

      final result = await api.post(
        AppLinkUrl.tellerWithdraw,
        body: {
          'account_number': request.accountNumber,
          'amount': request.amount,
          'customer_id_verified': request.customerIdVerified,
          'description': request.description,
        },
        token: token,
      );
      return WithdrawResponseModel.fromJson(result);
    } on DioException catch (e) {
      throw NetworkExceptions.getException(e);
    } catch (e) {
      throw NetworkExceptions.getException(e);
    }
  }
}
