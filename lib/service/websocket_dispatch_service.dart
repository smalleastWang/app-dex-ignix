import 'dart:async';
import 'dart:convert';

import 'package:iginx/core/extensions/dynamic_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/network/socket/websocket_manager.dart';
import 'package:iginx/domain/public/entities/public_trade_item.dart';
import 'package:iginx/domain/shared/entities/simple_ticker.dart';
import 'package:iginx/domain/shared/entities/single_ticker.dart';
import 'package:iginx/domain/shared/entities/user_asset_form_web_socket.dart';
import 'package:iginx/domain/shared/entities/websocket_message.dart';
import 'package:iginx/domain/shared/entities/websocket_topics_constants.dart';
import 'package:iginx/domain/shared/usecase/get_websocket_data_stream_use_case.dart';
import 'package:iginx/domain/shared/usecase/get_websocket_state_stream_use_case.dart';
import 'package:iginx/domain/user/entities/cross_equity_item.dart';
import 'package:iginx/domain/user/entities/open_order_item.dart';
import 'package:iginx/domain/user/entities/position_item.dart';
import 'package:iginx/domain/user/entities/trade_fill_item.dart';

class WebsocketDispatchService {
  final GetWebsocketDataStreamUseCase _getWebsocketDataStreamUseCase;
  final GetWebsocketStateStreamUseCase _getWebsocketStateStreamUseCase;

  WebsocketDispatchService(this._getWebsocketDataStreamUseCase, this._getWebsocketStateStreamUseCase);

  final StreamController<Map<String, SimpleTicker>> _simpleTicker =
      StreamController<Map<String, SimpleTicker>>.broadcast();

  final StreamController<SingleTicker> _singleTicker = StreamController<SingleTicker>.broadcast();

  final StreamController<PublicTradeItem> _publicTradeTicker = StreamController<PublicTradeItem>.broadcast();

  final StreamController<UserAssetFormWebSocket> _asset = StreamController<UserAssetFormWebSocket>.broadcast();

  final StreamController<PositionItem> _position = StreamController<PositionItem>.broadcast();

  final StreamController<OpenOrderItem> _trade = StreamController<OpenOrderItem>.broadcast();

  final StreamController<Map<String, CrossEquityItem>> _crossEquity =
      StreamController<Map<String, CrossEquityItem>>.broadcast();

  final StreamController<WebSocketState> _websocketState = StreamController<WebSocketState>.broadcast();

  final StreamController<TradeFillItem> _tradeFill = StreamController<TradeFillItem>.broadcast();

  Stream<Map<String, SimpleTicker>> getSimpleTickerStream() => _simpleTicker.stream;

  Stream<SingleTicker> getSingleTickerStream() => _singleTicker.stream;

  Stream<PublicTradeItem> getPublicTradeTickerStream() => _publicTradeTicker.stream;

  Stream<UserAssetFormWebSocket> getAssetStream() => _asset.stream;

  Stream<PositionItem> getPositionStream() => _position.stream;

  Stream<OpenOrderItem> getTradeStream() => _trade.stream;

  Stream<Map<String, CrossEquityItem>> getCrossEquityStream() => _crossEquity.stream;

  Stream<WebSocketState> getWebsocketStateStream() => _websocketState.stream;

  Stream<TradeFillItem> getTradeFillStream() => _tradeFill.stream;

  Future<void> initialize() async {
    (await _getWebsocketDataStreamUseCase.call(params: null)).listen(
      (WebSocketMessage data) {
        try {
          _dispatch(data);
        } catch (error) {
          error.log(
            message:
                "WebsocketDispatchService.onData, covert data failure, topic name: ${data.topic}, data: ${data.data}",
          );
        }
      },
      onError: (error) {
        error.log(message: "WebsocketDispatchService.onError");
      },
      onDone: () {
        "WebsocketDispatchService.onDone".log();
      },
    );

    (await _getWebsocketStateStreamUseCase.call(params: null)).listen((WebSocketState state) {
      _websocketState.add(state);
    });
  }

  void _dispatch(WebSocketMessage message) {
    final topicName = message.topic;
    if (topicName == AllTickerTopic.instance.value) {
      _simpleTicker.add(
        message.data.jsonToMap(
          keyExtractor: (SimpleTicker item) => item.key!,
          valueMapper: SimpleTicker.fromJson,
        ),
      );
    } else if (topicName.contains(TickerTopic.prefix)) {
      _singleTicker.add(
        SingleTicker.fromJson(jsonDecode(message.data)).copyWith(
          pairId: topicName.replaceAll(TickerTopic.prefix, ""),
        ),
      );
    } else if (topicName == PublicTradeTopic.instance.value) {
      _publicTradeTicker.add(PublicTradeItem.fromJson(jsonDecode(message.data)));
    } else if (topicName == UserAssetsTopic.instance.value) {
      _asset.add(UserAssetFormWebSocket.fromJson(jsonDecode(message.data)));
    } else if (topicName == PositionTopic.instance.value) {
      _position.add(PositionItem.fromJson(jsonDecode(message.data)));
    } else if (topicName == OpenOrdersTopic.instance.value) {
      _trade.add(OpenOrderItem.fromJson(jsonDecode(message.data)));
    } else if (topicName == CrossEquityTopic.instance.value) {
      if (message.data == "null") {
        _crossEquity.add({});
      } else {
        _crossEquity.add(
          message.data.jsonToMap(
            keyExtractor: (CrossEquityItem item) => item.coinCode!,
            valueMapper: CrossEquityItem.fromJson,
          ),
        );
      }
    } else if (topicName == TradeFillTopic.instance.value) {
      _tradeFill.add(TradeFillItem.fromJson(jsonDecode(message.data)));
    }
  }
}
