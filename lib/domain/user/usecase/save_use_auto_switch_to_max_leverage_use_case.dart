import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class SaveUseAutoSwitchToMaxLeverageUseCase extends UseCase<void, bool> {
  final UserRepository userRepository;

  SaveUseAutoSwitchToMaxLeverageUseCase(this.userRepository);

  @override
  Future<void> call({bool? params}) async {
    return await userRepository.saveUseAutoSwitchToMaxLeverage(params ?? false);
  }
}
