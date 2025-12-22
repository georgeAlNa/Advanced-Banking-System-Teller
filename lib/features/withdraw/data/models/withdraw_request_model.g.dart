// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdraw_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawRequestModel _$WithdrawRequestModelFromJson(
  Map<String, dynamic> json,
) => WithdrawRequestModel(
  accountNumber: json['account_number'] as String?,
  amount: (json['amount'] as num?)?.toDouble(),
  customerIdVerified: json['customer_id_verified'] as bool?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$WithdrawRequestModelToJson(
  WithdrawRequestModel instance,
) => <String, dynamic>{
  'account_number': instance.accountNumber,
  'amount': instance.amount,
  'customer_id_verified': instance.customerIdVerified,
  'description': instance.description,
};
