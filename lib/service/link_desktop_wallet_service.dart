import 'dart:async';

import 'package:iginx/core/extensions/dynamic_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/domain/shared/entities/websocket_message.dart';
import 'package:iginx/domain/shared/repositories/link_desktop_wallet_repository.dart';
import 'package:iginx/domain/shared/usecase/get_login_app_grant_data_stream_use_case.dart';
import 'package:iginx/domain/shared/usecase/subscribe_login_app_grant_use_case.dart';
import 'package:iginx/domain/shared/usecase/unsubscribe_login_app_grant_use_case.dart';
import 'package:iginx/domain/user/entities/login_app_grant.dart';

class LinkDesktopWalletService {
  final LinkDesktopWalletRepository _linkDesktopWalletRepository;
  final SubscribeLoginAppGrantUseCase _subscribeLoginAppGrantUseCase;
  final UnsubscribeLoginAppGrantUseCase _unsubscribeLoginAppGrantUseCase;
  final GetLoginAppGrantDataStreamUseCase _getLoginAppGrantDataStreamUseCase;

  final StreamController<LoginAppGrant> loginAppGrant = StreamController<LoginAppGrant>.broadcast();

  Stream<LoginAppGrant> getLoginAppGrantStream() => loginAppGrant.stream;

  LinkDesktopWalletService(
    this._linkDesktopWalletRepository,
  )   : _subscribeLoginAppGrantUseCase = SubscribeLoginAppGrantUseCase(_linkDesktopWalletRepository),
        _unsubscribeLoginAppGrantUseCase = UnsubscribeLoginAppGrantUseCase(_linkDesktopWalletRepository),
        _getLoginAppGrantDataStreamUseCase = GetLoginAppGrantDataStreamUseCase(_linkDesktopWalletRepository);

  Future<void> initialize() async {
    (await _getLoginAppGrantDataStreamUseCase.call(params: null)).listen(
      (WebSocketMessage data) {
        try {
          _dispatch(data);
        } catch (error) {
          error.log(
            message:
                "LinkDesktopWalletService.onData, covert data failure, topic name: ${data.topic}, data: ${data.data}",
          );
        }
      },
      onError: (error) {
        error.log(message: "LinkDesktopWalletService.onError");
      },
      onDone: () {
        "LinkDesktopWalletService.onDone".log();
      },
    );

    await _subscribeLoginAppGrantUseCase.call(params: null);
  }

  Future<void> unsubscribe() async {
    await _unsubscribeLoginAppGrantUseCase.call(params: null);
  }

  void _dispatch(WebSocketMessage message) {
    final topicName = message.topic;
    if (topicName == "login_app_grant") {
      loginAppGrant.add(
        message.data
            .jsonToMap(
              keyExtractor: (LoginAppGrant item) => item.accountId,
              valueMapper: LoginAppGrant.fromJson,
            )
            .values
            .first,
      );
    }
  }
}
