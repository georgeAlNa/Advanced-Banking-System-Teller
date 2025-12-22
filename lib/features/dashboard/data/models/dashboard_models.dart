import 'package:json_annotation/json_annotation.dart';

part 'dashboard_models.g.dart';

@JsonSerializable()
class DashboardSnapshotModel {
  final DashboardKpisModel kpis;
  final List<DashboardAlertModel> alerts;
  final List<DashboardActivityModel> recentActivity;

  const DashboardSnapshotModel({
    required this.kpis,
    required this.alerts,
    required this.recentActivity,
  });

  factory DashboardSnapshotModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardSnapshotModelFromJson(json);

  Map<String, dynamic> toJson() => _$DashboardSnapshotModelToJson(this);
}

@JsonSerializable()
class DashboardKpisModel {
  final int todayTransactions;
  final double totalDeposits;
  final double totalWithdrawals;

  const DashboardKpisModel({
    required this.todayTransactions,
    required this.totalDeposits,
    required this.totalWithdrawals,
  });

  factory DashboardKpisModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardKpisModelFromJson(json);

  Map<String, dynamic> toJson() => _$DashboardKpisModelToJson(this);

  DashboardKpisModel copyWith({
    int? todayTransactions,
    double? totalDeposits,
    double? totalWithdrawals,
  }) {
    return DashboardKpisModel(
      todayTransactions: todayTransactions ?? this.todayTransactions,
      totalDeposits: totalDeposits ?? this.totalDeposits,
      totalWithdrawals: totalWithdrawals ?? this.totalWithdrawals,
    );
  }
}

@JsonSerializable()
class DashboardAlertModel {
  final String id;
  final String title;
  final String message;
  final String severity; // low/medium/severe
  final String createdAt;

  const DashboardAlertModel({
    required this.id,
    required this.title,
    required this.message,
    required this.severity,
    required this.createdAt,
  });

  factory DashboardAlertModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardAlertModelFromJson(json);

  Map<String, dynamic> toJson() => _$DashboardAlertModelToJson(this);
}

@JsonSerializable()
class DashboardActivityModel {
  final String id;
  final String type; // deposit/withdraw/transfer
  final String actor; // teller name
  final double amount;
  final String createdAt;

  const DashboardActivityModel({
    required this.id,
    required this.type,
    required this.actor,
    required this.amount,
    required this.createdAt,
  });

  factory DashboardActivityModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardActivityModelFromJson(json);

  Map<String, dynamic> toJson() => _$DashboardActivityModelToJson(this);
}
