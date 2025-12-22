import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../logic/cubit/teller_withdraw_cubit.dart';
import '../widgets/withdraw_background.dart';
import '../widgets/withdraw_form_card.dart';
import '../widgets/withdraw_success_card.dart';

class TellerWithdrawScreen extends StatefulWidget {
  const TellerWithdrawScreen({super.key});

  @override
  State<TellerWithdrawScreen> createState() => _TellerWithdrawScreenState();
}

class _TellerWithdrawScreenState extends State<TellerWithdrawScreen> {
  final formKey = GlobalKey<FormState>();

  final accountCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final cubit = context.read<TellerWithdrawCubit>();
    accountCtrl.addListener(() => cubit.setAccountNumber(accountCtrl.text));
    amountCtrl.addListener(() => cubit.setAmountText(amountCtrl.text));
    descCtrl.addListener(() => cubit.setDescription(descCtrl.text));
  }

  @override
  void dispose() {
    accountCtrl.dispose();
    amountCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  void _clearForm() {
    accountCtrl.clear();
    amountCtrl.clear();
    descCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TellerWithdrawCubit, TellerWithdrawState>(
      listener: (context, state) {
        state.whenOrNull(
          error: (msg, _, __, ___, ____, _____) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(msg)));
          },
          success: (_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Withdrawal processed successfully.'),
              ),
            );
          },
        );
      },
      builder: (context, state) {
        final cubit = context.read<TellerWithdrawCubit>();

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              const WithdrawBackground(),
              SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 980.w),
                    child: Padding(
                      padding: EdgeInsets.all(20.r),
                      child: state.maybeWhen(
                        success: (data) => WithdrawSuccessCard(
                          data: data,
                          onNew: () {
                            cubit.reset();
                            _clearForm();
                          },
                        ),
                        orElse: () => WithdrawFormCard(
                          formKey: formKey,
                          accountCtrl: accountCtrl,
                          amountCtrl: amountCtrl,
                          descCtrl: descCtrl,
                          onSubmit: () => cubit.submit(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
