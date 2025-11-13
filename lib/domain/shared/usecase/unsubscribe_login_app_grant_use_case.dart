import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/shared/repositories/link_desktop_wallet_repository.dart';

class UnsubscribeLoginAppGrantUseCase implements UseCase<Future<void>, void> {
  final LinkDesktopWalletRepository _repository;

  UnsubscribeLoginAppGrantUseCase(this._repository);

  @override
  Future<void> call({required void params}) {
    _repository.unsubscribe("login_app_grant");
    return _repository.disconnect();
  }
}
