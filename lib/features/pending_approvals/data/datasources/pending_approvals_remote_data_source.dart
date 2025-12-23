import 'package:dio/dio.dart';

import '../../../../core/constants/shared_pref_keys.dart';
import '../../../../core/helpers/app_shared_preferences.dart';
import '../../../../core/networking/api_services_impl.dart';
import '../../../../core/networking/error/error_handler/network_exceptions.dart';
import '../../../../core/networking/app_link_url.dart';
import '../models/pending_approvals_models.dart';

abstract class PendingApprovalsRemoteDataSource {
  Future<PendingApprovalsResponseModel> getPendingApprovals({
    required int page,
  });
}

class PendingApprovalsRemoteDataSourceImpl
    implements PendingApprovalsRemoteDataSource {
  final ApiServicesImpl api;

  PendingApprovalsRemoteDataSourceImpl({required this.api});

  @override
  Future<PendingApprovalsResponseModel> getPendingApprovals({
    required int page,
  }) async {
    try {
      final token = AppSharedPreferences().getString(AppSharedPrefKeys.token);

      final result = await api.get(
        AppLinkUrl.pendingApprovals,
        queryParams: {'page': page.toString()},
        token: token,
      );

      return PendingApprovalsResponseModel.fromJson(result);
    } on DioException catch (e) {
      throw NetworkExceptions.getException(e);
    } catch (e) {
      throw NetworkExceptions.getException(e);
    }
  }
}
