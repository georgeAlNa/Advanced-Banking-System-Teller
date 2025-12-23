// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_approvals_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PendingApprovalsResponseModel _$PendingApprovalsResponseModelFromJson(
  Map<String, dynamic> json,
) => PendingApprovalsResponseModel(
  success: json['success'] as bool?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map(
            (e) => PendingApprovalItemModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      [],
  pagination: json['pagination'] == null
      ? null
      : PaginationModel.fromJson(json['pagination'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PendingApprovalsResponseModelToJson(
  PendingApprovalsResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'data': instance.data,
  'pagination': instance.pagination,
};

PaginationModel _$PaginationModelFromJson(Map<String, dynamic> json) =>
    PaginationModel(
      currentPage: (json['current_page'] as num?)?.toInt(),
      lastPage: (json['last_page'] as num?)?.toInt(),
      perPage: (json['per_page'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PaginationModelToJson(PaginationModel instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
      'per_page': instance.perPage,
      'total': instance.total,
    };

PendingApprovalItemModel _$PendingApprovalItemModelFromJson(
  Map<String, dynamic> json,
) => PendingApprovalItemModel(
  id: (json['id'] as num?)?.toInt(),
  referenceNumber: json['reference_number'] as String?,
  type: json['type'] as String?,
  status: json['status'] as String?,
  amount: (json['amount'] as num?)?.toDouble(),
  fee: (json['fee'] as num?)?.toDouble(),
  tax: (json['tax'] as num?)?.toDouble(),
  totalAmount: (json['total_amount'] as num?)?.toDouble(),
  sourceCurrency: json['source_currency'] as String?,
  destinationCurrency: json['destination_currency'] as String?,
  exchangeRate: (json['exchange_rate'] as num?)?.toDouble(),
  convertedAmount: (json['converted_amount'] as num?)?.toDouble(),
  balanceBefore: (json['balance_before'] as num?)?.toDouble(),
  balanceAfter: (json['balance_after'] as num?)?.toDouble(),
  destinationBalanceBefore: (json['destination_balance_before'] as num?)
      ?.toDouble(),
  destinationBalanceAfter: (json['destination_balance_after'] as num?)
      ?.toDouble(),
  description: json['description'] as String?,
  notes: json['notes'] as String?,
  category: json['category'] as String?,
  beneficiaryName: json['beneficiary_name'] as String?,
  beneficiaryAccount: json['beneficiary_account'] as String?,
  gatewayTransactionId: json['gateway_transaction_id'] as String?,
  requiresApproval: json['requires_approval'] as bool?,
  approvalLevel: json['approval_level'] as String?,
  isFlagged: json['is_flagged'] as bool?,
  flagReason: json['flag_reason'] as String?,
  riskScore: (json['risk_score'] as num?)?.toDouble(),
  scheduledAt: json['scheduled_at'] as String?,
  processedAt: json['processed_at'] as String?,
  approvedAt: json['approved_at'] as String?,
  rejectedAt: json['rejected_at'] as String?,
  completedAt: json['completed_at'] as String?,
  failedAt: json['failed_at'] as String?,
  failureReason: json['failure_reason'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  deletedAt: json['deleted_at'] as String?,
  account: json['account'] == null
      ? null
      : ApprovalAccountModel.fromJson(json['account'] as Map<String, dynamic>),
  destinationAccount: json['destination_account'] == null
      ? null
      : ApprovalAccountModel.fromJson(
          json['destination_account'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$PendingApprovalItemModelToJson(
  PendingApprovalItemModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'reference_number': instance.referenceNumber,
  'type': instance.type,
  'status': instance.status,
  'amount': instance.amount,
  'fee': instance.fee,
  'tax': instance.tax,
  'total_amount': instance.totalAmount,
  'source_currency': instance.sourceCurrency,
  'destination_currency': instance.destinationCurrency,
  'exchange_rate': instance.exchangeRate,
  'converted_amount': instance.convertedAmount,
  'balance_before': instance.balanceBefore,
  'balance_after': instance.balanceAfter,
  'destination_balance_before': instance.destinationBalanceBefore,
  'destination_balance_after': instance.destinationBalanceAfter,
  'description': instance.description,
  'notes': instance.notes,
  'category': instance.category,
  'beneficiary_name': instance.beneficiaryName,
  'beneficiary_account': instance.beneficiaryAccount,
  'gateway_transaction_id': instance.gatewayTransactionId,
  'requires_approval': instance.requiresApproval,
  'approval_level': instance.approvalLevel,
  'is_flagged': instance.isFlagged,
  'flag_reason': instance.flagReason,
  'risk_score': instance.riskScore,
  'scheduled_at': instance.scheduledAt,
  'processed_at': instance.processedAt,
  'approved_at': instance.approvedAt,
  'rejected_at': instance.rejectedAt,
  'completed_at': instance.completedAt,
  'failed_at': instance.failedAt,
  'failure_reason': instance.failureReason,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'deleted_at': instance.deletedAt,
  'account': instance.account,
  'destination_account': instance.destinationAccount,
};

ApprovalAccountModel _$ApprovalAccountModelFromJson(
  Map<String, dynamic> json,
) => ApprovalAccountModel(
  id: (json['id'] as num?)?.toInt(),
  accountNumber: json['account_number'] as String?,
  name: json['name'] as String?,
  type: json['type'] as String?,
  status: json['status'] as String?,
  balance: (json['balance'] as num?)?.toDouble(),
  availableBalance: (json['available_balance'] as num?)?.toDouble(),
  pendingBalance: (json['pending_balance'] as num?)?.toDouble(),
  currencyCode: json['currency_code'] as String?,
  interestRate: (json['interest_rate'] as num?)?.toDouble(),
  isPrimary: json['is_primary'] as bool?,
  dailyWithdrawalLimit: (json['daily_withdrawal_limit'] as num?)?.toDouble(),
  dailyTransferLimit: (json['daily_transfer_limit'] as num?)?.toDouble(),
  monthlyTransactionLimit: (json['monthly_transaction_limit'] as num?)
      ?.toDouble(),
  allowsInternational: json['allows_international'] as bool?,
  openedAt: json['opened_at'] as String?,
  closedAt: json['closed_at'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$ApprovalAccountModelToJson(
  ApprovalAccountModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'account_number': instance.accountNumber,
  'name': instance.name,
  'type': instance.type,
  'status': instance.status,
  'balance': instance.balance,
  'available_balance': instance.availableBalance,
  'pending_balance': instance.pendingBalance,
  'currency_code': instance.currencyCode,
  'interest_rate': instance.interestRate,
  'is_primary': instance.isPrimary,
  'daily_withdrawal_limit': instance.dailyWithdrawalLimit,
  'daily_transfer_limit': instance.dailyTransferLimit,
  'monthly_transaction_limit': instance.monthlyTransactionLimit,
  'allows_international': instance.allowsInternational,
  'opened_at': instance.openedAt,
  'closed_at': instance.closedAt,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};
