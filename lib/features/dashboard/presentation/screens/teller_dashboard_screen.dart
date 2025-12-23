import 'dart:math';

import 'package:advanced_banking_system_teller_web/core/helpers/extentions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/routing/routes.dart';
import '../../logic/cubit/teller_dashboard_cubit.dart';
import '../../logic/services/dashboard_event_bus.dart';
import '../../logic/services/dashboard_event_listener.dart';
import '../../logic/services/dashboard_events.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_quick_actions.dart';
import '../widgets/kpi_cards_row.dart';
import '../widgets/alerts_list.dart';
import '../widgets/recent_activity_table.dart';

class TellerDashboardScreen extends StatefulWidget {
  final DashboardEventBus eventBus;
  const TellerDashboardScreen({super.key, required this.eventBus});

  @override
  State<TellerDashboardScreen> createState() => _TellerDashboardScreenState();
}

class _TellerDashboardScreenState extends State<TellerDashboardScreen> {
  late final DashboardEventListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = DashboardEventListener(
      bus: widget.eventBus,
      cubit: context.read<TellerDashboardCubit>(),
    );

    _listener.start();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TellerDashboardCubit>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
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
              child: BlocBuilder<TellerDashboardCubit, TellerDashboardState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const SizedBox.shrink(),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (msg) => Center(
                      child: Text(
                        msg,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    success: (snapshot) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DashboardHeader(
                            title: 'Teller Dashboard',
                            subtitle:
                                'Live overview of today’s branch activity',
                          ),
                          verticalSpace(14),

                          // KPIs
                          KpiCardsRow(kpis: snapshot.kpis),
                          verticalSpace(16),
                          verticalSpace(12),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: OutlinedButton.icon(
                              onPressed: () => context.pushNamed(
                                Routes.pendingApprovalsScreen,
                              ),
                              icon: const Icon(
                                Icons.verified_user,
                                color: AppColors.whiteColor,
                              ),
                              label: const Text('Pending Approvals'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.whiteColor,
                                side: BorderSide(
                                  color: AppColors.whiteColor.withOpacity(0.35),
                                ),
                              ),
                            ),
                          ),
                          verticalSpace(12),

                          verticalSpace(12),

                          DashboardQuickActions(
                            onDeposit: () =>
                                context.pushNamed(Routes.tellerDepositScreen),
                            onWithdraw: () =>
                                context.pushNamed(Routes.tellerWithdrawScreen),
                          ),

                          verticalSpace(16),

                          Expanded(
                            child: LayoutBuilder(
                              builder: (_, c) {
                                final wide = c.maxWidth >= 980;
                                return wide
                                    ? Row(
                                        children: [
                                          Expanded(
                                            child: RecentActivityTable(
                                              items: snapshot.recentActivity,
                                            ),
                                          ),
                                          horizontalSpace(14),
                                          Expanded(
                                            child: AlertsList(
                                              items: snapshot.alerts,
                                            ),
                                          ),
                                        ],
                                      )
                                    : Column(
                                        children: [
                                          Expanded(
                                            child: RecentActivityTable(
                                              items: snapshot.recentActivity,
                                            ),
                                          ),
                                          verticalSpace(14),
                                          Expanded(
                                            child: AlertsList(
                                              items: snapshot.alerts,
                                            ),
                                          ),
                                        ],
                                      );
                              },
                            ),
                          ),

                          verticalSpace(12),

                          Align(
                            alignment: Alignment.centerLeft,
                            child: Wrap(
                              spacing: 10.w,
                              runSpacing: 10.h,
                              children: [
                                _SimBtn(
                                  label: 'Simulate Deposit',
                                  onTap: () => widget.eventBus.publish(
                                    TransactionCreated(
                                      amount: (50 + Random().nextInt(950))
                                          .toDouble(),
                                      type: 'deposit',
                                      actor: 'Teller 01',
                                    ),
                                  ),
                                ),
                                _SimBtn(
                                  label: 'Simulate Withdraw',
                                  onTap: () => widget.eventBus.publish(
                                    TransactionCreated(
                                      amount: (20 + Random().nextInt(500))
                                          .toDouble(),
                                      type: 'withdraw',
                                      actor: 'Teller 02',
                                    ),
                                  ),
                                ),
                                _SimBtn(
                                  label: 'Raise Alert',
                                  onTap: () => widget.eventBus.publish(
                                    AlertRaised(
                                      title: 'Suspicious Activity',
                                      message:
                                          'Multiple failed attempts detected.',
                                      severity: 'severe',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SimBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _SimBtn({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.whiteColor,
        side: BorderSide(color: AppColors.whiteColor.withOpacity(0.35)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      child: Text(label),
    );
  }
}
