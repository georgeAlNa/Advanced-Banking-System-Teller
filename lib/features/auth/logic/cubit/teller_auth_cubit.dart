import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/auth_session_model.dart';
import '../../data/repos/teller_auth_repo.dart';
import '../services/auth_method.dart';
import '../services/auth_strategy_factory.dart';

part 'teller_auth_state.dart';
part 'teller_auth_cubit.freezed.dart';

class TellerAuthCubit extends Cubit<TellerAuthState> {
  final TellerAuthRepo repo;
  final AuthStrategyFactory factory;

  TellerAuthCubit({
    required this.repo,
    AuthStrategyFactory? factory,
  })  : factory = factory ?? AuthStrategyFactory(),
        super(const TellerAuthState.ready(
          method: AuthMethod.password,
          username: '',
          password: '',
          phoneOrEmail: '',
          otp: '',
          ssoProvider: 'google',
          ssoToken: 'demo-sso-token',
        ));

  void changeMethod(AuthMethod method) {
    state.maybeWhen(
      ready: (m, u, p, pe, o, sp, st) {
        emit(TellerAuthState.ready(
          method: method,
          username: u,
          password: p,
          phoneOrEmail: pe,
          otp: o,
          ssoProvider: sp,
          ssoToken: st,
        ));
      },
      orElse: () {},
    );
  }

  void setUsername(String v) => _update(username: v);
  void setPassword(String v) => _update(password: v);
  void setPhoneOrEmail(String v) => _update(phoneOrEmail: v);
  void setOtp(String v) => _update(otp: v);
  void setSsoProvider(String v) => _update(ssoProvider: v);

  void _update({
    String? username,
    String? password,
    String? phoneOrEmail,
    String? otp,
    String? ssoProvider,
  }) {
    state.maybeWhen(
      ready: (m, u, p, pe, o, sp, st) {
        emit(TellerAuthState.ready(
          method: m,
          username: username ?? u,
          password: password ?? p,
          phoneOrEmail: phoneOrEmail ?? pe,
          otp: otp ?? o,
          ssoProvider: ssoProvider ?? sp,
          ssoToken: st,
        ));
      },
      orElse: () {},
    );
  }

  Future<void> login() async {
    final current = state;
    if (current is! _Ready) return;

    emit(const TellerAuthState.loading());

    try {
      final strategy = factory.create(
        repo: repo,
        method: current.method,
        username: current.username,
        password: current.password,
        phoneOrEmail: current.phoneOrEmail,
        otp: current.otp,
        ssoProvider: current.ssoProvider,
        ssoToken: current.ssoToken, // mock token
      );

      final session = await strategy.login();
      emit(TellerAuthState.success(session: session));
    } catch (e) {
      emit(TellerAuthState.error(message: e.toString()));
      emit(current);
    }
  }
}
