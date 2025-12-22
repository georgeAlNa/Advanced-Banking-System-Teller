import '../datasources/teller_dashboard_remote_data_source.dart';
import '../models/dashboard_models.dart';
import 'teller_dashboard_repo.dart';

class TellerDashboardRepoImpl implements TellerDashboardRepo {
  final TellerDashboardRemoteDataSource remote;

  TellerDashboardRepoImpl({required this.remote});

  @override
  Future<DashboardSnapshotModel> loadSnapshot() {
    return remote.fetchInitialSnapshot();
  }
}
