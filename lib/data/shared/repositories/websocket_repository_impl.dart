import 'package:iginx/core/network/socket/websocket_manager.dart';
import 'package:iginx/domain/shared/entities/websocket_message.dart';
import 'package:iginx/domain/shared/repositories/websocket_repository.dart';

class WebSocketRepositoryImpl implements WebSocketRepository {
  final WebsocketManager _manager;

  WebSocketRepositoryImpl({required WebsocketManager manager}) : _manager = manager;

  @override
  Future<void> connect() async {
    return _manager.connect();
  }

  @override
  Future<void> disconnect() async {
    return _manager.disconnect();
  }

  @override
  List<String> getSubscribedTopics() {
    return _manager.getSubscribedTopics();
  }

  @override
  Stream<WebSocketMessage> receiveSocketData() {
    return _manager.receiveSocketData();
  }

  @override
  Stream<WebSocketState> getSocketState() {
    return _manager.getSocketState();
  }

  @override
  Future<bool> subscribe(String topic) async {
    return _manager.subscribe(topic);
  }

  @override
  Future<bool> unsubscribe(String topic) async {
    return _manager.unsubscribe(topic);
  }

  @override
  Future<void> refreshUserToken(String userToken) async {
    return _manager.refreshUserToken(userToken);
  }
}
