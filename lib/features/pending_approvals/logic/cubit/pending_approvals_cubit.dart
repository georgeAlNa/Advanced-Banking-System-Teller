import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/pending_approvals_models.dart';
import '../services/pending_approvals_facade.dart';

part 'pending_approvals_state.dart';
part 'pending_approvals_cubit.freezed.dart';

class PendingApprovalsCubit extends Cubit<PendingApprovalsState> {
  final PendingApprovalsFacade facade;

  int _page = 1;

  PendingApprovalsCubit({required this.facade})
    : super(const PendingApprovalsState.initial());

  Future<void> load({int page = 1}) async {
    _page = page;
    emit(const PendingApprovalsState.loading());
    try {
      final res = await facade.loadPage(page);
      emit(
        PendingApprovalsState.success(
          items: res.data ?? [],
          pagination: res.pagination,
        ),
      );
    } catch (e) {
      emit(PendingApprovalsState.error(message: e.toString()));
    }
  }

  Future<void> next() async {
    final p = state.maybeWhen(success: (_, pag) => pag, orElse: () => null);
    if (p?.currentPage == null || p?.lastPage == null) return;
    if (p!.currentPage! >= p.lastPage!) return;
    await load(page: p.currentPage! + 1);
  }

  Future<void> prev() async {
    final p = state.maybeWhen(success: (_, pag) => pag, orElse: () => null);
    if (p?.currentPage == null) return;
    if (p!.currentPage! <= 1) return;
    await load(page: p.currentPage! - 1);
  }
}
