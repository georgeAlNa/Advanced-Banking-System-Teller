import 'package:freezed_annotation/freezed_annotation.dart';

part 'deposit_request_model.g.dart';

double? _toDouble(dynamic v) => v == null ? null : (v as num).toDouble();

@JsonSerializable()
class DepositRequestModel {
  @JsonKey(name: 'account_number')
  final String accountNumber;

  @JsonKey(fromJson: _toDouble)
  final double? amount;

  @JsonKey(name: 'payment_method')
  final String paymentMethod;

  final String? description;

  const DepositRequestModel({
    required this.accountNumber,
    required this.amount,
    required this.paymentMethod,
    this.description,
  });

  factory DepositRequestModel.fromJson(Map<String, dynamic> json) =>
      _$DepositRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$DepositRequestModelToJson(this);
}
