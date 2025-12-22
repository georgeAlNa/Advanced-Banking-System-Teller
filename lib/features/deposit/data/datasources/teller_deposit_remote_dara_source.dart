import 'package:advanced_banking_system_teller_web/core/constants/shared_pref_keys.dart';
import 'package:advanced_banking_system_teller_web/core/helpers/app_shared_preferences.dart';
import 'package:dio/dio.dart';

import '../../../../core/networking/api_services_impl.dart';
import '../../../../core/networking/error/error_handler/network_exceptions.dart';
import '../../../../core/networking/app_link_url.dart';
import '../models/deposit_request_model.dart';
import '../models/deposit_response_model.dart';

abstract class TellerDepositRemoteDataSource {
  Future<DepositResponseModel> deposit(DepositRequestModel request);
}

class TellerDepositRemoteDataSourceImp
    implements TellerDepositRemoteDataSource {
  final ApiServicesImpl api;

  TellerDepositRemoteDataSourceImp({required this.api});

  @override
  Future<DepositResponseModel> deposit(DepositRequestModel request) async {
    try {
      final sharedPref = AppSharedPreferences();
      final token = sharedPref.getString(AppSharedPrefKeys.token);

      final result = await api.post(
        AppLinkUrl.tellerDeposit,
        body: {
          'account_number': request.accountNumber,
          'amount': request.amount,
          'payment_method': request.paymentMethod,
          'description': request.description,
        },
        token: token,
      );

      return DepositResponseModel.fromJson(result);
    } on DioException catch (e) {
      throw NetworkExceptions.getException(e);
    } catch (e) {
      throw NetworkExceptions.getException(e);
    }
  }
}
