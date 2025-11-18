import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/shared/repositories/websocket_repository.dart';

class RefreshWebsocketUserTokenUseCase implements UseCase<Future<void>, String> {
  final WebSocketRepository _repository;

  RefreshWebsocketUserTokenUseCase(this._repository);

  @override
  Future<void> call({required String params}) {
    return _repository.refreshUserToken(params);
  }
}
