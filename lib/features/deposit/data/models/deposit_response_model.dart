import 'package:freezed_annotation/freezed_annotation.dart';

part 'deposit_response_model.g.dart';


double? _toDouble(dynamic v) => v == null ? null : (v as num).toDouble();

@JsonSerializable()
class DepositResponseModel {
  final bool? success;
  final String? message;
  final DepositDataModel? data;

  const DepositResponseModel({this.success, this.message, this.data});

  factory DepositResponseModel.fromJson(Map<String, dynamic> json) =>
      _$DepositResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$DepositResponseModelToJson(this);
}

@JsonSerializable()
class DepositDataModel {
  final int? id;

  @JsonKey(name: 'reference_number')
  final String? referenceNumber;

  final String? type;
  final String? status;

  @JsonKey(fromJson: _toDouble)
  final double? amount;

  @JsonKey(fromJson: _toDouble)
  final double? fee;

  @JsonKey(fromJson: _toDouble)
  final double? tax;

  @JsonKey(name: 'total_amount', fromJson: _toDouble)
  final double? totalAmount;

  @JsonKey(name: 'source_currency')
  final String? sourceCurrency;

  @JsonKey(name: 'destination_currency')
  final String? destinationCurrency;

  @JsonKey(name: 'exchange_rate', fromJson: _toDouble)
  final double? exchangeRate;

  @JsonKey(name: 'converted_amount', fromJson: _toDouble)
  final double? convertedAmount;

  @JsonKey(name: 'balance_before', fromJson: _toDouble)
  final double? balanceBefore;

  @JsonKey(name: 'balance_after', fromJson: _toDouble)
  final double? balanceAfter;

  @JsonKey(name: 'destination_balance_before', fromJson: _toDouble)
  final double? destinationBalanceBefore;

  @JsonKey(name: 'destination_balance_after', fromJson: _toDouble)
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
  final String? riskScore;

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

  final DepositAccountModel? account;

  const DepositDataModel({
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
  });

  factory DepositDataModel.fromJson(Map<String, dynamic> json) =>
      _$DepositDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$DepositDataModelToJson(this);
}

@JsonSerializable()
class DepositAccountModel {
  final int? id;

  @JsonKey(name: 'account_number')
  final String? accountNumber;

  final String? name;
  final String? type;
  final String? status;

  @JsonKey(fromJson: _toDouble)
  final double? balance;

  @JsonKey(name: 'available_balance', fromJson: _toDouble)
  final double? availableBalance;

  @JsonKey(name: 'pending_balance', fromJson: _toDouble)
  final double? pendingBalance;

  @JsonKey(name: 'currency_code')
  final String? currencyCode;

  @JsonKey(name: 'interest_rate', fromJson: _toDouble)
  final double? interestRate;

  @JsonKey(name: 'is_primary')
  final bool? isPrimary;

  @JsonKey(name: 'daily_withdrawal_limit', fromJson: _toDouble)
  final double? dailyWithdrawalLimit;

  @JsonKey(name: 'daily_transfer_limit', fromJson: _toDouble)
  final double? dailyTransferLimit;

  @JsonKey(name: 'monthly_transaction_limit', fromJson: _toDouble)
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

  const DepositAccountModel({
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

  factory DepositAccountModel.fromJson(Map<String, dynamic> json) =>
      _$DepositAccountModelFromJson(json);

  Map<String, dynamic> toJson() => _$DepositAccountModelToJson(this);
}
