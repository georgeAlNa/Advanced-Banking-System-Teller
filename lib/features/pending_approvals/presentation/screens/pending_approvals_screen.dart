import 'package:advanced_banking_system_teller_web/core/public_widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/routing/routes.dart';
import '../../logic/cubit/pending_approvals_cubit.dart';
import '../widgets/pending_approval_card.dart';
import '../widgets/pagination_bar.dart';

class PendingApprovalsScreen extends StatefulWidget {
  const PendingApprovalsScreen({super.key});

  @override
  State<PendingApprovalsScreen> createState() => _PendingApprovalsScreenState();
}

class _PendingApprovalsScreenState extends State<PendingApprovalsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PendingApprovalsCubit>().load(page: 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PendingApprovalsCubit>();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.blueColor, AppColors.cardBackgroundColor],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(20.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.whiteColor,
                        ),
                      ),
                      horizontalSpace(6),
                      Text(
                        'Pending Approvals',
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => cubit.load(page: 1),
                        icon: const Icon(
                          Icons.refresh,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ],
                  ),
                  verticalSpace(14),

                  Expanded(
                    child:
                        BlocBuilder<
                          PendingApprovalsCubit,
                          PendingApprovalsState
                        >(
                          builder: (context, state) {
                            return state.when(
                              initial: () => const SizedBox.shrink(),
                              loading: () => const LoadingWidget(),
                              error: (msg) => Center(
                                child: Text(
                                  msg,
                                  style: const TextStyle(
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                              ),
                              success: (items, pagination) {
                                if (items.isEmpty) {
                                  return const Center(
                                    child: Text(
                                      'No pending approvals.',
                                      style: TextStyle(
                                        color: AppColors.whiteColor,
                                      ),
                                    ),
                                  );
                                }

                                return Column(
                                  children: [
                                    Expanded(
                                      child: ListView.separated(
                                        itemCount: items.length,
                                        separatorBuilder: (_, __) =>
                                            verticalSpace(12),
                                        itemBuilder: (_, i) => Column(
                                          children: [
                                            PendingApprovalCard(item: items[i]),
                                            verticalSpace(8),
                                            Align(
                                              alignment: Alignment.centerRight,
                                              child: OutlinedButton(
                                                onPressed: () {
                                                  Navigator.pushNamed(
                                                    context,
                                                    Routes
                                                        .approveTransactionScreen,
                                                    arguments: items[i].id,
                                                  );
                                                },
                                                child: const Text('Approve'),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    verticalSpace(12),
                                    PaginationBar(
                                      pagination: pagination,
                                      onPrev: cubit.prev,
                                      onNext: cubit.next,
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
