import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../logic/cubit/transaction_approve_cubit.dart';
import '../widgets/approve_success_card.dart';
import '../widgets/approve_form_card.dart';

class TransactionApproveScreen extends StatefulWidget {
  final int transactionId;

  const TransactionApproveScreen({super.key, required this.transactionId});

  @override
  State<TransactionApproveScreen> createState() =>
      _TransactionApproveScreenState();
}

class _TransactionApproveScreenState extends State<TransactionApproveScreen> {
  final _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();

    final cubit = context.read<TransactionApproveCubit>();

    _ctrl.text = widget.transactionId.toString();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.setTransactionId(_ctrl.text);
    });

    _ctrl.addListener(() => cubit.setTransactionId(_ctrl.text));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TransactionApproveCubit, TransactionApproveState>(
      listener: (context, state) {
        state.whenOrNull(
          error: (msg, _) => ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg))),
        );
      },
      builder: (context, state) {
        final cubit = context.read<TransactionApproveCubit>();

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.blueColor,
                      AppColors.cardBackgroundColor,
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 980.w),
                    child: Padding(
                      padding: EdgeInsets.all(20.r),
                      child: state.maybeWhen(
                        success: (data) => ApproveSuccessCard(
                          data: data,
                          onNew: () {
                            cubit.reset();
                            _ctrl.text = widget.transactionId.toString();
                            cubit.setTransactionId(_ctrl.text);
                          },
                        ),
                        orElse: () => ApproveFormCard(
                          controller: _ctrl,
                          state: state,
                          onSubmit: cubit.submit,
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
