import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class GetKLineSubIndicatorUseCase extends UseCase<String?, void> {
  final UserRepository userRepository;

  GetKLineSubIndicatorUseCase(this.userRepository);

  @override
  Future<String?> call({required void params}) async {
    return await userRepository.getKLineSubIndicator();
  }
}
