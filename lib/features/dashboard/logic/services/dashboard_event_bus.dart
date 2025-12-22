import 'dart:async';
import 'dashboard_events.dart';

class DashboardEventBus {
  final _controller = StreamController<DashboardEvent>.broadcast();

  Stream<DashboardEvent> get stream => _controller.stream;

  void publish(DashboardEvent event) => _controller.add(event);

  void dispose() => _controller.close();
}
