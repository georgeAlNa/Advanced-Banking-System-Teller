import '../../../../core/networking/error/error_handler/network_exceptions.dart';
import '../../../../core/networking/network_info.dart';
import '../datasources/pending_approvals_remote_data_source.dart';
import '../models/pending_approvals_models.dart';
import 'pending_approvals_repo.dart';

class PendingApprovalsRepoImpl implements PendingApprovalsRepo {
  final NetworkInfo networkInfo;
  final PendingApprovalsRemoteDataSource remote;

  PendingApprovalsRepoImpl(this.networkInfo, {required this.remote});

  @override
  Future<PendingApprovalsResponseModel> getPendingApprovals({required int page}) async {
    if (await networkInfo.isConnected) {
      try {
        return await remote.getPendingApprovals(page: page);
      } catch (e) {
        throw NetworkExceptions.getException(e);
      }
    } else {
      throw const NetworkExceptions.noInternetConnection();
    }
  }
}
