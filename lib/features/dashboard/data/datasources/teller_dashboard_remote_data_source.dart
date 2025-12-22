import '../models/dashboard_models.dart';

abstract class TellerDashboardRemoteDataSource {
  Future<DashboardSnapshotModel> fetchInitialSnapshot();

}

class TellerDashboardRemoteDataSourceImp implements TellerDashboardRemoteDataSource {
  @override
  Future<DashboardSnapshotModel> fetchInitialSnapshot() async {
    await Future.delayed(const Duration(milliseconds: 450));

    return DashboardSnapshotModel(
      kpis: const DashboardKpisModel(
        todayTransactions: 26,
        totalDeposits: 12850.00,
        totalWithdrawals: 4620.00,
      ),
      alerts: const [
        DashboardAlertModel(
          id: 'a1',
          title: 'Large Withdrawal',
          message: 'Withdrawal over daily threshold requires review.',
          severity: 'severe',
          createdAt: 'Today 10:12',
        ),
        DashboardAlertModel(
          id: 'a2',
          title: 'System Notice',
          message: 'Scheduled maintenance tonight at 11:30 PM.',
          severity: 'medium',
          createdAt: 'Today 09:05',
        ),
      ],
      recentActivity: const [
        DashboardActivityModel(
          id: 't1',
          type: 'deposit',
          actor: 'Teller 01',
          amount: 1200,
          createdAt: '10:02',
        ),
        DashboardActivityModel(
          id: 't2',
          type: 'withdraw',
          actor: 'Teller 02',
          amount: 400,
          createdAt: '09:41',
        ),
      ],
    );
  }
}
