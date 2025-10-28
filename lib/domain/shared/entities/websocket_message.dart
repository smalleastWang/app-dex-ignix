import 'package:freezed_annotation/freezed_annotation.dart';

part 'websocket_message.freezed.dart';

@freezed
abstract class WebSocketMessage with _$WebSocketMessage {
  const factory WebSocketMessage({required String topic, required String data}) = _WebSocketMessage;
}
