import 'dart:async';
import 'dart:convert';

import 'package:ignix/core/extensions/dynamic_ext.dart';
import 'package:ignix/core/network/socket/websocket_manager.dart';
import 'package:ignix/core/network/socket/websocket_manager_v1.dart';
import 'package:ignix/data/transfer/entities/trade_order_book_resp.dart';
import 'package:ignix/domain/shared/entities/websocket_message.dart';
import 'package:ignix/domain/shared/entities/websocket_topics_constants.dart';

class WebsocketDispatchServiceV1 {
  final WebsocketManagerV1 _websocketManagerV1;

  WebsocketDispatchServiceV1(this._websocketManagerV1);


  Stream<WebSocketMessage> get websocketDataStream => _websocketManagerV1.receiveSocketData();
  Stream<WebSocketState> get websocketStateStream => _websocketManagerV1.getSocketState();


  final StreamController<WebSocketState> _websocketState = StreamController<WebSocketState>.broadcast();
  final StreamController<TradeOrderBookResp> _orderBook = StreamController<TradeOrderBookResp>.broadcast();


  Stream<WebSocketState> getWebsocketStateStream() => _websocketState.stream;
  Stream<TradeOrderBookResp> getTradeOrderBookStream() => _orderBook.stream;


  Future<void> initialize() async {
    websocketDataStream.listen(
      (WebSocketMessage data) {
        try {
          _dispatch(data);
        } catch (error) {
          error.log(
            message:
                "WebsocketDispatchServiceV1.onData, covert data failure, topic name: ${data.topic}, data: ${data.data}",
          );
        }
      },
      onError: (error) {
        error.log(message: "WebsocketDispatchServiceV1.onError");
      },
      onDone: () {
        "WebsocketDispatchServiceV1.onDone".log();
      },
    );

    websocketStateStream.listen((WebSocketState state) {
      _websocketState.add(state);
    });
  }

  void _dispatch(WebSocketMessage message) {
    final topicName = message.topic;
    if (topicName == OrdersBookTopic.instance.value) {
      _orderBook.add(
        TradeOrderBookResp.fromJson(jsonDecode(message.data)),
      );
    }
  }
}
