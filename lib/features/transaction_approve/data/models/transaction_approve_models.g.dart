// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_approve_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApproveTransactionResponseModel _$ApproveTransactionResponseModelFromJson(
  Map<String, dynamic> json,
) => ApproveTransactionResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : ApprovedTransactionModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ApproveTransactionResponseModelToJson(
  ApproveTransactionResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

ApprovedTransactionModel _$ApprovedTransactionModelFromJson(
  Map<String, dynamic> json,
) => ApprovedTransactionModel(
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
);

Map<String, dynamic> _$ApprovedTransactionModelToJson(
  ApprovedTransactionModel instance,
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
};
