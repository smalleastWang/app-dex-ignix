import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class GetUseAutoSwitchToMaxLeverageUseCase extends UseCase<bool, void> {
  final UserRepository userRepository;

  GetUseAutoSwitchToMaxLeverageUseCase(this.userRepository);

  @override
  Future<bool> call({void params}) async {
    return userRepository.getUseAutoSwitchToMaxLeverage();
  }
}
