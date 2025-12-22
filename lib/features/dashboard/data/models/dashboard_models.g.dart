// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardSnapshotModel _$DashboardSnapshotModelFromJson(
  Map<String, dynamic> json,
) => DashboardSnapshotModel(
  kpis: DashboardKpisModel.fromJson(json['kpis'] as Map<String, dynamic>),
  alerts: (json['alerts'] as List<dynamic>)
      .map((e) => DashboardAlertModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  recentActivity: (json['recentActivity'] as List<dynamic>)
      .map((e) => DashboardActivityModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DashboardSnapshotModelToJson(
  DashboardSnapshotModel instance,
) => <String, dynamic>{
  'kpis': instance.kpis,
  'alerts': instance.alerts,
  'recentActivity': instance.recentActivity,
};

DashboardKpisModel _$DashboardKpisModelFromJson(Map<String, dynamic> json) =>
    DashboardKpisModel(
      todayTransactions: (json['todayTransactions'] as num).toInt(),
      totalDeposits: (json['totalDeposits'] as num).toDouble(),
      totalWithdrawals: (json['totalWithdrawals'] as num).toDouble(),
    );

Map<String, dynamic> _$DashboardKpisModelToJson(DashboardKpisModel instance) =>
    <String, dynamic>{
      'todayTransactions': instance.todayTransactions,
      'totalDeposits': instance.totalDeposits,
      'totalWithdrawals': instance.totalWithdrawals,
    };

DashboardAlertModel _$DashboardAlertModelFromJson(Map<String, dynamic> json) =>
    DashboardAlertModel(
      id: json['id'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      severity: json['severity'] as String,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$DashboardAlertModelToJson(
  DashboardAlertModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'message': instance.message,
  'severity': instance.severity,
  'createdAt': instance.createdAt,
};

DashboardActivityModel _$DashboardActivityModelFromJson(
  Map<String, dynamic> json,
) => DashboardActivityModel(
  id: json['id'] as String,
  type: json['type'] as String,
  actor: json['actor'] as String,
  amount: (json['amount'] as num).toDouble(),
  createdAt: json['createdAt'] as String,
);

Map<String, dynamic> _$DashboardActivityModelToJson(
  DashboardActivityModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'actor': instance.actor,
  'amount': instance.amount,
  'createdAt': instance.createdAt,
};
