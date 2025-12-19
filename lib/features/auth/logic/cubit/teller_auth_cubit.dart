import 'package:flutter/cupertino.dart';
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

  TellerAuthCubit({required this.repo, AuthStrategyFactory? factory})
    : factory = factory ?? AuthStrategyFactory(),
      super(
        const TellerAuthState.ready(
          method: AuthMethod.password,
          email: '',
          password: '',
          phoneOrEmail: '',
          otp: '',
          ssoProvider: 'google',
          ssoToken: 'demo-sso-token',
        ),
      );

  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneOrEmailController = TextEditingController();
  final otpController = TextEditingController();

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    phoneOrEmailController.dispose();
    otpController.dispose();
    return super.close();
  }

  void changeMethod(AuthMethod method) {
    state.maybeWhen(
      ready: (m, email, password, phoneOrEmail, otp, ssoProvider, ssoToken) {
        emit(
          TellerAuthState.ready(
            method: method,
            email: email,
            password: password,
            phoneOrEmail: phoneOrEmail,
            otp: otp,
            ssoProvider: ssoProvider,
            ssoToken: ssoToken,
          ),
        );
      },
      orElse: () {},
    );
  }

  void setEmail(String v) => _update(email: v);
  void setPassword(String v) => _update(password: v);
  void setPhoneOrEmail(String v) => _update(phoneOrEmail: v);
  void setOtp(String v) => _update(otp: v);
  void setSsoProvider(String v) => _update(ssoProvider: v);

  void _update({
    String? email,
    String? password,
    String? phoneOrEmail,
    String? otp,
    String? ssoProvider,
  }) {
    state.maybeWhen(
      ready: (m, e, p, pe, o, sp, st) {
        emit(
          TellerAuthState.ready(
            method: m,
            email: email ?? e,
            password: password ?? p,
            phoneOrEmail: phoneOrEmail ?? pe,
            otp: otp ?? o,
            ssoProvider: ssoProvider ?? sp,
            ssoToken: st,
          ),
        );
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
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        phoneOrEmail: current.phoneOrEmail,
        otp: current.otp,
        ssoProvider: current.ssoProvider,
        ssoToken: current.ssoToken,
      );

      final session = await strategy.login();
      emit(TellerAuthState.success(session: session));
    } catch (e) {
      emit(TellerAuthState.error(message: e.toString()));
      emit(current);
    }
  }
}
