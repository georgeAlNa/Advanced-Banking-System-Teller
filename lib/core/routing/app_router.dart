import 'package:advanced_banking_system_teller_web/features/auth/logic/cubit/teller_auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/auth/presentation/screens/teller_login_screen.dart';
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

      default:
        return null;
    }
  }
}
