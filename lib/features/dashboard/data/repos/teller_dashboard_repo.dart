import '../models/dashboard_models.dart';

abstract class TellerDashboardRepo {
  Future<DashboardSnapshotModel> loadSnapshot();
}
