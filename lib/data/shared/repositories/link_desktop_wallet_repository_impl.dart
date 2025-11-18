import 'package:ignix/core/network/socket/websocket_manager.dart';
import 'package:ignix/domain/shared/entities/websocket_message.dart';
import 'package:ignix/domain/shared/repositories/link_desktop_wallet_repository.dart';

class LinkDesktopWalletRepositoryImpl implements LinkDesktopWalletRepository {
  final WebsocketManager _manager;

  LinkDesktopWalletRepositoryImpl({required WebsocketManager manager}) : _manager = manager;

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
  Future<bool> subscribe(String topic) async {
    return _manager.subscribe(topic);
  }

  @override
  Future<bool> unsubscribe(String topic) async {
    return _manager.unsubscribe(topic);
  }
}
