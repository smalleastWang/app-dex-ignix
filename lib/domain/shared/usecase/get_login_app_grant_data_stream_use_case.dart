import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/shared/entities/websocket_message.dart';
import 'package:ignix/domain/shared/repositories/link_desktop_wallet_repository.dart';

class GetLoginAppGrantDataStreamUseCase extends UseCase<Stream<WebSocketMessage>, void> {
  final LinkDesktopWalletRepository _repository;

  GetLoginAppGrantDataStreamUseCase(this._repository);

  @override
  FutureOr<Stream<WebSocketMessage>> call({required void params}) {
    return _repository.receiveSocketData();
  }
}
