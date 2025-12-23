import 'package:flutter_test/flutter_test.dart';

import 'package:advanced_banking_system_teller_web/features/dashboard/logic/services/dashboard_event_bus.dart';
import 'package:advanced_banking_system_teller_web/features/dashboard/logic/services/dashboard_events.dart';

void main() {
  test('DashboardEventBus publishes events to stream', () async {
    final bus = DashboardEventBus();

    final event = TransactionCreated(amount: 123, type: 'deposit', actor: 'Teller 01');

    final future = expectLater(
      bus.stream,
      emits(isA<TransactionCreated>()),
    );

    bus.publish(event);

    await future;
    bus.dispose();
  });
}
