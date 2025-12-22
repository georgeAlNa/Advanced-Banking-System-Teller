import 'dart:async';
import '../cubit/teller_dashboard_cubit.dart';
import 'dashboard_event_bus.dart';
import 'dashboard_events.dart';

class DashboardEventListener {
  final DashboardEventBus bus;
  final TellerDashboardCubit cubit;

  StreamSubscription? _sub;

  DashboardEventListener({
    required this.bus,
    required this.cubit,
  });

  void start() {
    _sub ??= bus.stream.listen(_onEvent);
  }

  void stop() {
    _sub?.cancel();
    _sub = null;
  }

  void _onEvent(DashboardEvent event) {
    cubit.updateFromEvent(event);
  }
}
