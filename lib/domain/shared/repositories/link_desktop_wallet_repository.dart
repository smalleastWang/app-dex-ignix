import 'package:iginx/domain/shared/entities/websocket_message.dart';

abstract class LinkDesktopWalletRepository {
  Stream<WebSocketMessage> receiveSocketData();

  Future<void> connect();

  Future<void> disconnect();

  Future<bool> subscribe(String topic);

  Future<bool> unsubscribe(String topic);

  List<String> getSubscribedTopics();
}
