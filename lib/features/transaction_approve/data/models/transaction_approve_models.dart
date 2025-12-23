import 'package:json_annotation/json_annotation.dart';

part 'transaction_approve_models.g.dart';

@JsonSerializable()
class ApproveTransactionResponseModel {
  final bool? success;
  final String? message;
  final ApprovedTransactionModel? data;

  const ApproveTransactionResponseModel({this.success, this.message, this.data});

  factory ApproveTransactionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ApproveTransactionResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApproveTransactionResponseModelToJson(this);
}

@JsonSerializable()
class ApprovedTransactionModel {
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

  const ApprovedTransactionModel({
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
  });

  factory ApprovedTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$ApprovedTransactionModelFromJson(json);

  Map<String, dynamic> toJson() => _$ApprovedTransactionModelToJson(this);
}
