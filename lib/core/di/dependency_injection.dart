import 'package:advanced_banking_system_teller_web/features/dashboard/data/datasources/teller_dashboard_remote_data_source.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/teller_auth_remote_data_source.dart';
import '../../features/auth/data/repos/teller_auth_repo.dart';
import '../../features/auth/data/repos/teller_auth_repo_impl.dart';
import '../../features/auth/logic/cubit/teller_auth_cubit.dart';
import '../../features/dashboard/data/repos/teller_dashboard_repo.dart';
import '../../features/dashboard/data/repos/teller_dashboard_repo_impl.dart';
import '../../features/dashboard/logic/cubit/teller_dashboard_cubit.dart';
import '../../features/dashboard/logic/services/dashboard_event_bus.dart';
import '../../features/deposit/data/datasources/teller_deposit_remote_dara_source.dart';
import '../../features/deposit/data/repos/teller_deposit_repo.dart';
import '../../features/deposit/data/repos/teller_deposit_repo_impl.dart';
import '../../features/deposit/logic/cubit/teller_deposit_cubit.dart';
import '../../features/withdraw/data/datasources/teller_withdraw_remote_data_source.dart';
import '../../features/withdraw/data/repos/teller_withdraw_repo.dart';
import '../../features/withdraw/data/repos/teller_withdraw_repo_impl.dart';
import '../../features/withdraw/logic/cubit/teller_withdraw_cubit.dart';
import '../networking/api_services_impl.dart';
import '../networking/crud_dio.dart';
import '../networking/network_info.dart';

final getIt = GetIt.instance;

Future<void> setupGetit() async {
  //! teller_auth

  // data source
  getIt.registerLazySingleton<TellerAuthRemoteDataSource>(
    () => TellerAuthRemoteDataSourceImp(apiServicesImpl: getIt()),
  );
  // repo
  getIt.registerLazySingleton<TellerAuthRepo>(
    () => TellerAuthRepoImpl(remote: getIt(), networkInfo: getIt()),
  );
  // cubit
  getIt.registerFactory<TellerAuthCubit>(
    () => TellerAuthCubit(repo: getIt<TellerAuthRepo>()),
  );

  //! teller - Dashboard

  getIt.registerLazySingleton<DashboardEventBus>(() => DashboardEventBus());

  // data source
  getIt.registerLazySingleton<TellerDashboardRemoteDataSource>(
    () => TellerDashboardRemoteDataSourceImp(),
  );
  // repo
  getIt.registerLazySingleton<TellerDashboardRepo>(
    () => TellerDashboardRepoImpl(remote: getIt()),
  );

  // cubit
  getIt.registerFactory<TellerDashboardCubit>(
    () => TellerDashboardCubit(repo: getIt()),
  );

  //! teller_deposit

  // data source
  getIt.registerLazySingleton<TellerDepositRemoteDataSource>(
    () => TellerDepositRemoteDataSourceImp(api: getIt()),
  );

  // repo
  getIt.registerLazySingleton<TellerDepositRepo>(
    () => TellerDepositRepoImpl(remote: getIt(), networkInfo: getIt()),
  );

  // cubit
  getIt.registerFactory<TellerDepositCubit>(
    () =>
        TellerDepositCubit(repo: getIt(), eventBus: getIt<DashboardEventBus>()),
  );

  //! teller_withdraw

  // data source
  getIt.registerLazySingleton<TellerWithdrawRemoteDataSource>(
    () => TellerWithdrawRemoteDataSourceImp(api: getIt()),
  );

  // repo
  getIt.registerLazySingleton<TellerWithdrawRepo>(
    () => TellerWithdrawRepoImpl(networkInfo: getIt(), remote: getIt()),
  );

  // cubit
  getIt.registerFactory<TellerWithdrawCubit>(
    () => TellerWithdrawCubit(
      repo: getIt(),
      eventBus: getIt<DashboardEventBus>(),
    ),
  );

  //! Core

  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImp(internetConnectionChecker: getIt()),
  );

  getIt.registerLazySingleton(() => CrudDio());
  getIt.registerLazySingleton(() => ApiServicesImpl());

  //! External

  final sharedPreference = await SharedPreferences.getInstance();
  getIt.registerLazySingleton(() => sharedPreference);
  getIt.registerLazySingleton(() => Dio());
  getIt.registerLazySingleton(() => InternetConnectionChecker.createInstance());
}
