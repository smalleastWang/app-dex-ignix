import 'package:iginx/core/network/socket/websocket_manager.dart';
import 'package:iginx/domain/shared/entities/websocket_message.dart';

abstract class WebSocketRepository {
  Stream<WebSocketMessage> receiveSocketData();

  Stream<WebSocketState> getSocketState();

  Future<void> connect();

  Future<void> disconnect();

  Future<bool> subscribe(String topic);

  Future<bool> unsubscribe(String topic);

  List<String> getSubscribedTopics();

  Future<void> refreshUserToken(String userToken);
}
