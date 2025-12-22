sealed class DashboardEvent {}

class TransactionCreated extends DashboardEvent {
  final double amount;
  final String type; // deposit/withdraw/transfer
  final String actor;

  TransactionCreated({
    required this.amount,
    required this.type,
    required this.actor,
  });
}

class TransactionPosted extends DashboardEvent {
  final double amount;
  final String type;

  TransactionPosted({required this.amount, required this.type});
}

class AlertRaised extends DashboardEvent {
  final String title;
  final String message;
  final String severity;

  AlertRaised({
    required this.title,
    required this.message,
    required this.severity,
  });
}
