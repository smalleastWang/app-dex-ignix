import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/shared/repositories/websocket_repository.dart';

class UnsubscribeTopicUseCase implements UseCase<Future<bool>, String> {
  final WebSocketRepository _repository;

  UnsubscribeTopicUseCase(this._repository);

  @override
  Future<bool> call({required String params}) {
    return _repository.unsubscribe(params);
  }
}
