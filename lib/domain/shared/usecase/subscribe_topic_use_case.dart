import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/shared/repositories/websocket_repository.dart';

class SubscribeTopicUseCase implements UseCase<Future<bool>, String> {
  final WebSocketRepository _repository;

  SubscribeTopicUseCase(this._repository);

  @override
  Future<bool> call({required String params}) {
    return _repository.subscribe(params);
  }
}
