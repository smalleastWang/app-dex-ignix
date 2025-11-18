import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/shared/repositories/link_desktop_wallet_repository.dart';

class SubscribeLoginAppGrantUseCase implements UseCase<Future<bool>, void> {
  final LinkDesktopWalletRepository _repository;

  SubscribeLoginAppGrantUseCase(this._repository);

  @override
  Future<bool> call({required void params}) async {
    await _repository.connect();
    return _repository.subscribe("login_app_grant");
  }
}
