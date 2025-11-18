import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/service/websocket_dispatch_service.dart';

typedef HeartbeatUpdateCallback<T> = Function(T);

class TypedHeartbeatObserver<T> {
  final HeartbeatUpdateCallback<T> callback;
  final Type type;

  TypedHeartbeatObserver(this.callback) : type = T;

  bool matches(dynamic value) => value is T;

  void call(dynamic value) => callback(value as T);
}

class GlobalService {
  final List<TypedHeartbeatObserver<dynamic>> _heartbeatObservers = [];

  Future<void> initialize() async {
    getIt<WebsocketDispatchService>().getSimpleTickerStream().listen(_updateTickerAsHeartbeat);
    getIt<WebsocketDispatchService>().getPublicTradeTickerStream().listen(_updateTickerAsHeartbeat);
  }

  _updateTickerAsHeartbeat(dynamic value) {
    for (var observer in _heartbeatObservers) {
      if (observer.matches(value)) {
        observer.call(value);
      }
    }
  }

  void registerHeartbeatObserver<T>(HeartbeatUpdateCallback<T> observer) {
    _heartbeatObservers.add(TypedHeartbeatObserver<T>(observer));
  }

  void unregisterTickerObserver<T>(HeartbeatUpdateCallback<T> observer) {
    _heartbeatObservers.remove(TypedHeartbeatObserver<T>(observer));
  }
}
