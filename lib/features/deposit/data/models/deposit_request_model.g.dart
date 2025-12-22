// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deposit_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DepositRequestModel _$DepositRequestModelFromJson(Map<String, dynamic> json) =>
    DepositRequestModel(
      accountNumber: json['account_number'] as String,
      amount: _toDouble(json['amount']),
      paymentMethod: json['payment_method'] as String,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$DepositRequestModelToJson(
  DepositRequestModel instance,
) => <String, dynamic>{
  'account_number': instance.accountNumber,
  'amount': instance.amount,
  'payment_method': instance.paymentMethod,
  'description': instance.description,
};
