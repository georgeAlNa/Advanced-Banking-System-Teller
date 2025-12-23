import '../../data/models/pending_approvals_models.dart';
import '../../data/repos/pending_approvals_repo.dart';

class PendingApprovalsFacade {
  final PendingApprovalsRepo repo;

  PendingApprovalsFacade({required this.repo});

  Future<PendingApprovalsResponseModel> loadPage(int page) {
    return repo.getPendingApprovals(page: page);
  }
}
