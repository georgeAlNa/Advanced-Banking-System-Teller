import 'package:dio/dio.dart';

import '../../../../core/constants/shared_pref_keys.dart';
import '../../../../core/helpers/app_shared_preferences.dart';
import '../../../../core/networking/api_services_impl.dart';
import '../../../../core/networking/error/error_handler/network_exceptions.dart';
import '../../../../core/networking/app_link_url.dart';
import '../models/transaction_approve_models.dart';

abstract class TransactionApproveRemoteDataSource {
  Future<ApprovedTransactionModel> approve({required int transactionId});
}

class TransactionApproveRemoteDataSourceImpl implements TransactionApproveRemoteDataSource {
  final ApiServicesImpl api;

  TransactionApproveRemoteDataSourceImpl({required this.api});

  @override
  Future<ApprovedTransactionModel> approve({required int transactionId}) async {
    try {
      final token = AppSharedPreferences().getString(AppSharedPrefKeys.token);

      final result = await api.post(
        AppLinkUrl.tellerApprove(transactionId),
        token: token,
      );

      final parsed = ApproveTransactionResponseModel.fromJson(result);

      if (parsed.success != true) {
        throw Exception(parsed.message ?? 'Transaction not approved');
      }

      final tx = parsed.data;
      if (tx == null) throw Exception('Invalid response: missing data');

      return tx;
    } on DioException catch (e) {
      throw NetworkExceptions.getException(e);
    } catch (e) {
      throw NetworkExceptions.getException(e);
    }
  }
}
