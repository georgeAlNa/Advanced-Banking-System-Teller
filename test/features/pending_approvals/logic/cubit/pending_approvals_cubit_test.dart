import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:advanced_banking_system_teller_web/features/pending_approvals/data/models/pending_approvals_models.dart';
import 'package:advanced_banking_system_teller_web/features/pending_approvals/logic/cubit/pending_approvals_cubit.dart';
import 'package:advanced_banking_system_teller_web/features/pending_approvals/logic/services/pending_approvals_facade.dart';

class _MockFacade extends Mock implements PendingApprovalsFacade {}

class _MockResponse extends Mock implements PendingApprovalsResponseModel {}

class _MockItem extends Mock implements PendingApprovalItemModel {}

class _MockPagination extends Mock implements PaginationModel {}

void main() {
  late PendingApprovalsFacade facade;

  setUp(() {
    facade = _MockFacade();
  });

  PendingApprovalsResponseModel _buildResponse({
    required List<PendingApprovalItemModel> items,
    required PaginationModel pagination,
  }) {
    final res = _MockResponse();
    when(() => res.data).thenReturn(items);
    when(() => res.pagination).thenReturn(pagination);
    return res;
  }

  blocTest<PendingApprovalsCubit, PendingApprovalsState>(
    'emits [loading, success] when load succeeds',
    build: () {
      final item = _MockItem();
      final pag = _MockPagination();

      when(() => pag.currentPage).thenReturn(1);
      when(() => pag.lastPage).thenReturn(1);

      when(
        () => facade.loadPage(1),
      ).thenAnswer((_) async => _buildResponse(items: [item], pagination: pag));

      return PendingApprovalsCubit(facade: facade);
    },
    act: (cubit) async => cubit.load(page: 1),
    expect: () => [
      const PendingApprovalsState.loading(),
      isA<PendingApprovalsState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Success'),
      ),
    ],
    verify: (_) {
      verify(() => facade.loadPage(1)).called(1);
    },
  );

  blocTest<PendingApprovalsCubit, PendingApprovalsState>(
    'emits [loading, error] when load throws',
    build: () {
      when(() => facade.loadPage(1)).thenThrow(Exception('fail'));
      return PendingApprovalsCubit(facade: facade);
    },
    act: (cubit) async => cubit.load(page: 1),
    expect: () => [
      const PendingApprovalsState.loading(),
      isA<PendingApprovalsState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Error'),
      ),
    ],
  );

  blocTest<PendingApprovalsCubit, PendingApprovalsState>(
    'next() loads next page when currentPage < lastPage',
    build: () {
      final item1 = _MockItem();
      final item2 = _MockItem();

      final pag1 = _MockPagination();
      when(() => pag1.currentPage).thenReturn(1);
      when(() => pag1.lastPage).thenReturn(2);

      final pag2 = _MockPagination();
      when(() => pag2.currentPage).thenReturn(2);
      when(() => pag2.lastPage).thenReturn(2);

      when(() => facade.loadPage(1)).thenAnswer(
        (_) async => _buildResponse(items: [item1], pagination: pag1),
      );
      when(() => facade.loadPage(2)).thenAnswer(
        (_) async => _buildResponse(items: [item2], pagination: pag2),
      );

      return PendingApprovalsCubit(facade: facade);
    },
    act: (cubit) async {
      await cubit.load(page: 1);
      await cubit.next();
    },
    expect: () => [
      const PendingApprovalsState.loading(),
      isA<PendingApprovalsState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Success'),
      ),
      const PendingApprovalsState.loading(),
      isA<PendingApprovalsState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Success'),
      ),
    ],
    verify: (_) {
      verify(() => facade.loadPage(1)).called(1);
      verify(() => facade.loadPage(2)).called(1);
    },
  );

  blocTest<PendingApprovalsCubit, PendingApprovalsState>(
    'prev() loads previous page when currentPage > 1',
    build: () {
      final item1 = _MockItem();
      final item2 = _MockItem();

      final pag2 = _MockPagination();
      when(() => pag2.currentPage).thenReturn(2);
      when(() => pag2.lastPage).thenReturn(2);

      final pag1 = _MockPagination();
      when(() => pag1.currentPage).thenReturn(1);
      when(() => pag1.lastPage).thenReturn(2);

      when(() => facade.loadPage(2)).thenAnswer(
        (_) async => _buildResponse(items: [item2], pagination: pag2),
      );
      when(() => facade.loadPage(1)).thenAnswer(
        (_) async => _buildResponse(items: [item1], pagination: pag1),
      );

      return PendingApprovalsCubit(facade: facade);
    },
    act: (cubit) async {
      await cubit.load(page: 2);
      await cubit.prev();
    },
    expect: () => [
      const PendingApprovalsState.loading(),
      isA<PendingApprovalsState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Success'),
      ),
      const PendingApprovalsState.loading(),
      isA<PendingApprovalsState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Success'),
      ),
    ],
    verify: (_) {
      verify(() => facade.loadPage(2)).called(1);
      verify(() => facade.loadPage(1)).called(1);
    },
  );

  blocTest<PendingApprovalsCubit, PendingApprovalsState>(
    'next() does nothing when already at last page',
    build: () {
      final item = _MockItem();
      final pag = _MockPagination();
      when(() => pag.currentPage).thenReturn(1);
      when(() => pag.lastPage).thenReturn(1);

      when(
        () => facade.loadPage(1),
      ).thenAnswer((_) async => _buildResponse(items: [item], pagination: pag));

      return PendingApprovalsCubit(facade: facade);
    },
    act: (cubit) async {
      await cubit.load(page: 1);
      await cubit.next();
    },
    expect: () => [
      const PendingApprovalsState.loading(),
      isA<PendingApprovalsState>().having(
        (s) => s.runtimeType.toString(),
        'type',
        contains('Success'),
      ),
    ],
    verify: (_) {
      verify(() => facade.loadPage(1)).called(1);
      verifyNever(() => facade.loadPage(2));
    },
  );
}
