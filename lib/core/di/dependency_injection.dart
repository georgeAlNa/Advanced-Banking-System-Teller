import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/teller_auth_remote_data_source.dart';
import '../../features/auth/data/repos/teller_auth_repo.dart';
import '../../features/auth/data/repos/teller_auth_repo_impl.dart';
import '../../features/auth/logic/cubit/teller_auth_cubit.dart';
import '../networking/api_services_impl.dart';
import '../networking/crud_dio.dart';
import '../networking/network_info.dart';

final getIt = GetIt.instance;

Future<void> setupGetit() async {
  //! teller_auth

  getIt.registerLazySingleton<TellerAuthRemoteDataSource>(
    () => TellerAuthRemoteDataSourceImp(apiServicesImpl: getIt()),
  );

  getIt.registerLazySingleton<TellerAuthRepo>(
    () => TellerAuthRepoImpl(remote: getIt(), networkInfo: getIt()),
  );

  getIt.registerFactory<TellerAuthCubit>(
    () => TellerAuthCubit(repo: getIt<TellerAuthRepo>()),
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
