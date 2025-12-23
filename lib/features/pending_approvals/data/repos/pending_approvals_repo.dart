import '../models/pending_approvals_models.dart';

abstract class PendingApprovalsRepo {
  Future<PendingApprovalsResponseModel> getPendingApprovals({
    required int page,
  });
}
