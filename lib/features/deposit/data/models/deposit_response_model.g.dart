// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deposit_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DepositResponseModel _$DepositResponseModelFromJson(
  Map<String, dynamic> json,
) => DepositResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : DepositDataModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DepositResponseModelToJson(
  DepositResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

DepositDataModel _$DepositDataModelFromJson(Map<String, dynamic> json) =>
    DepositDataModel(
      id: (json['id'] as num?)?.toInt(),
      referenceNumber: json['reference_number'] as String?,
      type: json['type'] as String?,
      status: json['status'] as String?,
      amount: _toDouble(json['amount']),
      fee: _toDouble(json['fee']),
      tax: _toDouble(json['tax']),
      totalAmount: _toDouble(json['total_amount']),
      sourceCurrency: json['source_currency'] as String?,
      destinationCurrency: json['destination_currency'] as String?,
      exchangeRate: _toDouble(json['exchange_rate']),
      convertedAmount: _toDouble(json['converted_amount']),
      balanceBefore: _toDouble(json['balance_before']),
      balanceAfter: _toDouble(json['balance_after']),
      destinationBalanceBefore: _toDouble(json['destination_balance_before']),
      destinationBalanceAfter: _toDouble(json['destination_balance_after']),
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
      riskScore: json['risk_score'] as String?,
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
          : DepositAccountModel.fromJson(
              json['account'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$DepositDataModelToJson(DepositDataModel instance) =>
    <String, dynamic>{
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
    };

DepositAccountModel _$DepositAccountModelFromJson(Map<String, dynamic> json) =>
    DepositAccountModel(
      id: (json['id'] as num?)?.toInt(),
      accountNumber: json['account_number'] as String?,
      name: json['name'] as String?,
      type: json['type'] as String?,
      status: json['status'] as String?,
      balance: _toDouble(json['balance']),
      availableBalance: _toDouble(json['available_balance']),
      pendingBalance: _toDouble(json['pending_balance']),
      currencyCode: json['currency_code'] as String?,
      interestRate: _toDouble(json['interest_rate']),
      isPrimary: json['is_primary'] as bool?,
      dailyWithdrawalLimit: _toDouble(json['daily_withdrawal_limit']),
      dailyTransferLimit: _toDouble(json['daily_transfer_limit']),
      monthlyTransactionLimit: _toDouble(json['monthly_transaction_limit']),
      allowsInternational: json['allows_international'] as bool?,
      openedAt: json['opened_at'] as String?,
      closedAt: json['closed_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$DepositAccountModelToJson(
  DepositAccountModel instance,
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
