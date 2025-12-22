import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../logic/cubit/teller_deposit_cubit.dart';
import '../widgets/deposit_background.dart';
import '../widgets/deposit_form_card.dart';
import '../widgets/deposit_success_card.dart';

class TellerDepositScreen extends StatefulWidget {
  const TellerDepositScreen({super.key});

  @override
  State<TellerDepositScreen> createState() => _TellerDepositScreenState();
}

class _TellerDepositScreenState extends State<TellerDepositScreen> {
  final formKey = GlobalKey<FormState>();

  final accountCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final cubit = context.read<TellerDepositCubit>();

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
    return BlocConsumer<TellerDepositCubit, TellerDepositState>(
      listener: (context, state) {
        state.whenOrNull(
          error: (msg, _, __, ___, ____, _____) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(msg)));
          },
          success: (_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Deposit processed successfully.')),
            );
          },
        );
      },
      builder: (context, state) {
        final cubit = context.read<TellerDepositCubit>();

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              const DepositBackground(),
              SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 980.w),
                    child: Padding(
                      padding: EdgeInsets.all(20.r),
                      child: state.maybeWhen(
                        success: (data) => DepositSuccessCard(
                          data: data,
                          onNew: () {
                            cubit.reset();
                            _clearForm();
                          },
                        ),
                        orElse: () => DepositFormCard(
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
