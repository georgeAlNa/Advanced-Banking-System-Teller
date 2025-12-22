import 'package:json_annotation/json_annotation.dart';

part 'withdraw_request_model.g.dart';

@JsonSerializable()
class WithdrawRequestModel {
  @JsonKey(name: 'account_number')
  final String? accountNumber;

  final double? amount;

  @JsonKey(name: 'customer_id_verified')
  final bool? customerIdVerified;

  final String? description;

  const WithdrawRequestModel({
    this.accountNumber,
    this.amount,
    this.customerIdVerified,
    this.description,
  });

  factory WithdrawRequestModel.fromJson(Map<String, dynamic> json) =>
      _$WithdrawRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawRequestModelToJson(this);
}
