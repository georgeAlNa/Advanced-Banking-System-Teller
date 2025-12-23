import 'package:advanced_banking_system_teller_web/features/auth/logic/cubit/teller_auth_cubit.dart';
import 'package:advanced_banking_system_teller_web/features/dashboard/logic/cubit/teller_dashboard_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/auth/presentation/screens/teller_login_screen.dart';
import '../../features/dashboard/logic/services/dashboard_event_bus.dart';
import '../../features/dashboard/presentation/screens/teller_dashboard_screen.dart';
import '../../features/deposit/logic/cubit/teller_deposit_cubit.dart';
import '../../features/deposit/presentation/screens/teller_deposit_screen.dart';
import '../../features/pending_approvals/logic/cubit/pending_approvals_cubit.dart';
import '../../features/pending_approvals/presentation/screens/pending_approvals_screen.dart';
import '../../features/transaction_approve/logic/cubit/transaction_approve_cubit.dart';
import '../../features/transaction_approve/presentation/screens/transaction_approve_screen.dart';
import '../../features/withdraw/logic/cubit/teller_withdraw_cubit.dart';
import '../../features/withdraw/presentation/screens/teller_withdraw_screen.dart';
import '../di/dependency_injection.dart';
import 'routes.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<TellerAuthCubit>(),
            child: TellerLoginScreen(),
          ),
        );
      case Routes.dashBoardScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<TellerDashboardCubit>(),
            child: TellerDashboardScreen(eventBus: getIt<DashboardEventBus>()),
          ),
        );
      case Routes.tellerDepositScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<TellerDepositCubit>(),
            child: const TellerDepositScreen(),
          ),
        );
      case Routes.tellerWithdrawScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<TellerWithdrawCubit>(),
            child: const TellerWithdrawScreen(),
          ),
        );
      case Routes.pendingApprovalsScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<PendingApprovalsCubit>(),
            child: const PendingApprovalsScreen(),
          ),
        );
      case Routes.approveTransactionScreen:
        final txId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<TransactionApproveCubit>(),
            child: TransactionApproveScreen(transactionId: txId),
          ),
        );

      default:
        return null;
    }
  }
}
