import 'package:json_annotation/json_annotation.dart';

part 'pending_approvals_models.g.dart';

@JsonSerializable()
class PendingApprovalsResponseModel {
  final bool? success;

  @JsonKey(defaultValue: <PendingApprovalItemModel>[])
  final List<PendingApprovalItemModel>? data;

  final PaginationModel? pagination;

  const PendingApprovalsResponseModel({
    this.success,
    this.data,
    this.pagination,
  });

  factory PendingApprovalsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PendingApprovalsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PendingApprovalsResponseModelToJson(this);
}

@JsonSerializable()
class PaginationModel {
  @JsonKey(name: 'current_page')
  final int? currentPage;

  @JsonKey(name: 'last_page')
  final int? lastPage;

  @JsonKey(name: 'per_page')
  final int? perPage;

  final int? total;

  const PaginationModel({
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) =>
      _$PaginationModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationModelToJson(this);
}

@JsonSerializable()
class PendingApprovalItemModel {
  final int? id;

  @JsonKey(name: 'reference_number')
  final String? referenceNumber;

  final String? type;
  final String? status;

  final double? amount;
  final double? fee;
  final double? tax;

  @JsonKey(name: 'total_amount')
  final double? totalAmount;

  @JsonKey(name: 'source_currency')
  final String? sourceCurrency;

  @JsonKey(name: 'destination_currency')
  final String? destinationCurrency;

  @JsonKey(name: 'exchange_rate')
  final double? exchangeRate;

  @JsonKey(name: 'converted_amount')
  final double? convertedAmount;

  @JsonKey(name: 'balance_before')
  final double? balanceBefore;

  @JsonKey(name: 'balance_after')
  final double? balanceAfter;

  @JsonKey(name: 'destination_balance_before')
  final double? destinationBalanceBefore;

  @JsonKey(name: 'destination_balance_after')
  final double? destinationBalanceAfter;

  final String? description;
  final String? notes;
  final String? category;

  @JsonKey(name: 'beneficiary_name')
  final String? beneficiaryName;

  @JsonKey(name: 'beneficiary_account')
  final String? beneficiaryAccount;

  @JsonKey(name: 'gateway_transaction_id')
  final String? gatewayTransactionId;

  @JsonKey(name: 'requires_approval')
  final bool? requiresApproval;

  @JsonKey(name: 'approval_level')
  final String? approvalLevel;

  @JsonKey(name: 'is_flagged')
  final bool? isFlagged;

  @JsonKey(name: 'flag_reason')
  final String? flagReason;

  @JsonKey(name: 'risk_score')
  final double? riskScore;

  @JsonKey(name: 'scheduled_at')
  final String? scheduledAt;

  @JsonKey(name: 'processed_at')
  final String? processedAt;

  @JsonKey(name: 'approved_at')
  final String? approvedAt;

  @JsonKey(name: 'rejected_at')
  final String? rejectedAt;

  @JsonKey(name: 'completed_at')
  final String? completedAt;

  @JsonKey(name: 'failed_at')
  final String? failedAt;

  @JsonKey(name: 'failure_reason')
  final String? failureReason;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @JsonKey(name: 'deleted_at')
  final String? deletedAt;

  final ApprovalAccountModel? account;

  @JsonKey(name: 'destination_account')
  final ApprovalAccountModel? destinationAccount;

  const PendingApprovalItemModel({
    this.id,
    this.referenceNumber,
    this.type,
    this.status,
    this.amount,
    this.fee,
    this.tax,
    this.totalAmount,
    this.sourceCurrency,
    this.destinationCurrency,
    this.exchangeRate,
    this.convertedAmount,
    this.balanceBefore,
    this.balanceAfter,
    this.destinationBalanceBefore,
    this.destinationBalanceAfter,
    this.description,
    this.notes,
    this.category,
    this.beneficiaryName,
    this.beneficiaryAccount,
    this.gatewayTransactionId,
    this.requiresApproval,
    this.approvalLevel,
    this.isFlagged,
    this.flagReason,
    this.riskScore,
    this.scheduledAt,
    this.processedAt,
    this.approvedAt,
    this.rejectedAt,
    this.completedAt,
    this.failedAt,
    this.failureReason,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.account,
    this.destinationAccount,
  });

  factory PendingApprovalItemModel.fromJson(Map<String, dynamic> json) =>
      _$PendingApprovalItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$PendingApprovalItemModelToJson(this);
}

@JsonSerializable()
class ApprovalAccountModel {
  final int? id;

  @JsonKey(name: 'account_number')
  final String? accountNumber;

  final String? name;
  final String? type;
  final String? status;

  final double? balance;

  @JsonKey(name: 'available_balance')
  final double? availableBalance;

  @JsonKey(name: 'pending_balance')
  final double? pendingBalance;

  @JsonKey(name: 'currency_code')
  final String? currencyCode;

  @JsonKey(name: 'interest_rate')
  final double? interestRate;

  @JsonKey(name: 'is_primary')
  final bool? isPrimary;

  @JsonKey(name: 'daily_withdrawal_limit')
  final double? dailyWithdrawalLimit;

  @JsonKey(name: 'daily_transfer_limit')
  final double? dailyTransferLimit;

  @JsonKey(name: 'monthly_transaction_limit')
  final double? monthlyTransactionLimit;

  @JsonKey(name: 'allows_international')
  final bool? allowsInternational;

  @JsonKey(name: 'opened_at')
  final String? openedAt;

  @JsonKey(name: 'closed_at')
  final String? closedAt;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  const ApprovalAccountModel({
    this.id,
    this.accountNumber,
    this.name,
    this.type,
    this.status,
    this.balance,
    this.availableBalance,
    this.pendingBalance,
    this.currencyCode,
    this.interestRate,
    this.isPrimary,
    this.dailyWithdrawalLimit,
    this.dailyTransferLimit,
    this.monthlyTransactionLimit,
    this.allowsInternational,
    this.openedAt,
    this.closedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory ApprovalAccountModel.fromJson(Map<String, dynamic> json) =>
      _$ApprovalAccountModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApprovalAccountModelToJson(this);
}
